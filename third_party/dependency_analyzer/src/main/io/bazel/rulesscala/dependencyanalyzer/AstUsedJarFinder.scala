package io.bazel.rulesscala.dependencyanalyzer

import scala.collection.mutable
import scala.reflect.io.AbstractFile
import scala.tools.nsc.Global

class AstUsedJarFinder(
  global: Global
) {
  import global._

  def findUsedJars: Map[AbstractFile, Global#Position] = {
    val jars = collection.mutable.Map[AbstractFile, global.Position]()
    val visitedTrees = mutable.Set.empty[Tree]

    def recordUse(source: AbstractFile, pos: Position): Unit = {
      // We prefer to report locations which have information (e.g.
      // we don't want NoPosition).
      if (!jars.contains(source) || !jars(source).isDefined) {
        jars.put(source, pos)
      }
    }

    def handleType(tpe: Type, pos: Position): Unit = {
      val sym = tpe.typeSymbol
      val assocFile = sym.associatedFile
      if (assocFile.path.endsWith(".class"))
        assocFile.underlyingSource.foreach { source =>
          recordUse(source, pos)
        }
    }

    def exploreType(tpe: Type, pos: Position): Unit = {
      handleType(tpe, pos)
      tpe.typeArgs.foreach(exploreType(_, pos))
    }

    def exploreClassfileAnnotArg(arg: ClassfileAnnotArg, pos: Position): Unit = {
      arg match {
        case LiteralAnnotArg(value) =>
          exploreConstant(value, pos)
        case ArrayAnnotArg(args) =>
          args.foreach(exploreClassfileAnnotArg(_, pos))
        case NestedAnnotArg(info) =>
          exploreAnnotationInfo(info)
        case _ =>
      }
    }
    def exploreAnnotationInfo(annot: AnnotationInfo): Unit = {
      // It would be nice if we could just do
      //    fullyExploreTree(annot.tree)
      // Unfortunately that tree is synthetic and hence doesn't have
      // positions attached. Hence we examine the components that
      // go into that tree separately, as those do have positions.
      exploreType(annot.tpe, annot.pos)
      annot.scalaArgs.foreach(fullyExploreTree)
      annot.javaArgs.values.foreach(exploreClassfileAnnotArg(_, annot.pos))
    }

    def exploreConstant(value: Constant, pos: Position): Unit = {
      value.value match {
        case tpe: Type =>
          exploreType(tpe, pos)
        case _ =>
      }
    }

    def fullyExploreTree(tree: Tree): Unit = {
      def visitNode(tree: Tree): Unit = {
        tree match {
          case node: TypeTree =>
            if (node.original != null) {
              fullyExploreTree(node.original)
            }
          case node: Literal =>
            // We should examine OriginalTreeAttachment but that was only
            // added in 2.12.4, so include a version check
            ScalaVersion.conditional(
              Some("2.12.4"),
              None,
              """
              node.attachments
                .get[global.treeChecker.OriginalTreeAttachment]
                .foreach { attach =>
                  fullyExploreTree(attach.original)
                }
            """
            )

            exploreConstant(node.value, tree.pos)
          case _ =>
        }

        // If this expression is the result of a macro, then we
        // should also examine the original macro expression
        tree.attachments
          .get[global.treeChecker.MacroExpansionAttachment]
          .foreach { attach =>
            fullyExploreTree(attach.expandee)
          }

        val shouldExamine =
          tree match {
            case select: Select if select.symbol.isDefaultGetter =>
              false
            case _ =>
              true
          }

        if (shouldExamine) {
          if (tree.hasSymbolField) {
            tree.symbol.annotations
              // We skip annotations without positions. The reason for
              // this is the case of
              //   @SomeAnnotation class A
              //   class B extends A
              // Now assuming A and B are in separate packages, while
              // examining B we will examine A as well, and hence
              // examine A's annotations. However we don't wish to examine
              // A's annotations as we don't care about those details of A.
              // Hence we only examine annotations with positions (hence,
              // they were defined in the same compilation unit and thus
              // matter).
              .filter(_.pos.isDefined)
              .foreach(exploreAnnotationInfo)
          }
          if (tree.tpe != null) {
            exploreType(tree.tpe, tree.pos)
          }
        }
      }

      // handle possible cycles in macro expandees
      if (!visitedTrees.contains(tree)) {
        visitedTrees += tree
        tree.foreach(visitNode)
      }
    }

    currentRun.units.foreach { unit =>
      fullyExploreTree(unit.body)
    }
    jars.toMap
  }

  /**
   * The jars of the types, objects and package object members that the source
   * itself names. Unlike [findUsedJars], this leaves out what only the compiler
   * wrote: inferred types, implicit arguments and views, and macro expansions.
   */
  def findNamedJars: Map[AbstractFile, Global#Position] = {
    val jars = mutable.Map[AbstractFile, global.Position]()
    val visitedTrees = mutable.Set[Tree]()

    def recordSymbol(symbol: Symbol, pos: Position): Unit = {
      val named = symbol != null && symbol != NoSymbol &&
        (symbol.isType || symbol.isModule || symbol.owner.isPackageObjectClass)
      if (named) {
        // Before 2.12.13, an object with a companion class has no file of its own.
        List(symbol, symbol.companionSymbol)
          .map(_.associatedFile)
          .find(_.path.endsWith(".class"))
          .flatMap(_.underlyingSource)
          .filterNot(source => jars.get(source).exists(_.isDefined))
          .foreach(jars.put(_, pos))
      }
    }

    def recordType(tpe: Type, pos: Position): Unit =
      tpe.foreach {
        case TypeRef(_, symbol, _) => recordSymbol(symbol, pos)
        case SingleType(_, symbol) => recordSymbol(symbol, pos)
        case ThisType(symbol)      => recordSymbol(symbol, pos)
        // The type symbol of the others is the class of a value or a result.
        case _ =>
      }

    def recordAnnotationArg(arg: ClassfileAnnotArg, pos: Position): Unit =
      arg match {
        case LiteralAnnotArg(Constant(tpe: Type)) => recordType(tpe, pos)
        case LiteralAnnotArg(Constant(symbol: Symbol)) => recordSymbol(symbol.owner, pos)
        case ArrayAnnotArg(args) => args.foreach(recordAnnotationArg(_, pos))
        case NestedAnnotArg(info) => recordAnnotation(info)
        case _ =>
      }

    def recordAnnotation(annotation: AnnotationInfo): Unit = {
      // For named and default arguments, scalaArgs can hold only references to local values.
      named.traverse(annotation.original)
      annotation.javaArgs.values.foreach(recordAnnotationArg(_, annotation.pos))
    }

    def isUnresolved(tree: Tree): Boolean =
      tree match {
        case ref: RefTree                    => ref.symbol == null || ref.symbol == NoSymbol
        case _: TypeTreeWithDeferredRefCheck => true
        case _                               => false
      }

    object named extends Traverser {
      override def traverse(tree: Tree): Unit =
        // The attachments can form a cycle.
        if (visitedTrees.add(tree)) {
          tree.attachments
            .get[global.treeChecker.MacroExpansionAttachment]
            .map(_.expandee)
            .filter(_ ne tree) match {
            case Some(expandee) => traverse(expandee)
            case None           => traverseWritten(tree)
          }
        }

      private def traverseWritten(tree: Tree): Unit =
        tree match {
          case view: ApplyImplicitView   => traverseTrees(view.args)
          case call: ApplyToImplicitArgs => traverse(call.fun)
          case node: TypeTree =>
            if (node.original != null) {
              traverse(node.original)
              // Scalac keeps some written names only in the type.
              if (node.original.exists(isUnresolved)) {
                recordType(node.tpe, node.pos)
              }
            }
          case literal: Literal =>
            // The compiler inlined a constant, but the source names its owner.
            // See findUsedJars for the version check.
            ScalaVersion.conditional(
              Some("2.12.4"),
              None,
              """
              literal.attachments
                .get[global.treeChecker.OriginalTreeAttachment]
                .foreach(attachment => traverse(attachment.original))
            """
            )
            literal.value.value match {
              case tpe: Type => recordType(tpe, tree.pos)
              case _         =>
            }
          // Scalac rewrites `List[A]()` to `Nil`, which has A only in its type.
          case ref: RefTree
              if ref.symbol == definitions.NilModule && !ref.tpe.isInstanceOf[SingletonType] =>
            recordType(ref.tpe, ref.pos)
          // The compiler adds the call. What it takes from the source is in the main call.
          case _: RefTree if tree.symbol != null && tree.symbol.isDefaultGetter =>
          case Import(qualifier, selectors) =>
            traverse(qualifier)
            selectors.filterNot(_.name == nme.WILDCARD).foreach { selector =>
              recordSymbol(qualifier.tpe.member(selector.name.toTermName), tree.pos)
              recordSymbol(qualifier.tpe.member(selector.name.toTypeName), tree.pos)
            }
          case template: Template =>
            // A first parent without an original has inferred type arguments, or
            // is the superclass that scalac inserted at the position of a trait.
            template.parents match {
              case (first: TypeTree) :: rest
                  if first.original == null &&
                    !rest.headOption.exists(_.pos.focus == first.pos.focus) =>
                recordSymbol(first.tpe.typeSymbolDirect, first.pos)
              case _ =>
            }
            super.traverse(template)
          case _ =>
            if (tree.isInstanceOf[RefTree]) {
              recordSymbol(tree.symbol, tree.pos)
            }
            if (tree.isInstanceOf[MemberDef]) {
              tree.symbol.annotations.filter(_.pos.isDefined).foreach(recordAnnotation)
            }
            super.traverse(tree)
        }
    }

    currentRun.units.filterNot(_.isJava).foreach(unit => named.traverse(unit.body))
    jars.toMap
  }
}
