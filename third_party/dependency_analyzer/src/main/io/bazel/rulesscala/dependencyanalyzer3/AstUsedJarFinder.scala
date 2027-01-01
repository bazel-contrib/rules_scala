package io.bazel.rulesscala.dependencyanalyzer


import scala.collection.mutable
import dotty.tools.io.AbstractFile
import dotty.tools.dotc.CompilationUnit
import dotty.tools.dotc.ast.tpd.*
import dotty.tools.dotc.ast.untpd
import dotty.tools.dotc.util.SourcePosition
import dotty.tools.dotc.core.Types.Type
import dotty.tools.dotc.core.Constants.*
import dotty.tools.dotc.core.Flags
import dotty.tools.dotc.core.Contexts.*
import dotty.tools.dotc.core.Symbols.*
import dotty.tools.dotc.core.StdNames.nme
import dotty.tools.dotc.core.NameKinds

extension (value: String) {
  def isTastyFile: Boolean = value.endsWith(".tasty")
  def isClassFile: Boolean = value.endsWith(".class")
}

class AstUsedJarFinder {
  private def recordJar(
      jars: mutable.Map[AbstractFile, SourcePosition],
      sym: Symbol,
      pos: SourcePosition
  )(using Context): Unit = if sym.exists then {
    val file = sym.associatedFile
    if file != null && (file.path.isTastyFile || file.path.isClassFile) then {
      val jar = CompilerCompat.jarOfAssociatedFile(file)
      // We prefer to report locations which have information (e.g.
      // we don't want NoPosition).
      if !jars.get(jar).exists(_.exists) then jars.put(jar, pos)
    }
  }

  // Only annotations with a position were written in this compilation unit.
  // The others come from dependencies, such as those of A in `class B extends A`.
  private def writtenAnnotations(sym: Symbol)(using Context): List[Tree] =
    sym.annotations
      .filter(_.tree.sourcePos.exists)
      .filterNot(_.symbol.showFullName.startsWith("scala.annotation.internal."))
      .map(_.tree)

  def findUsedJars(using Context): Map[AbstractFile, SourcePosition] = {
    val jars = collection.mutable.Map[AbstractFile, SourcePosition]()
    val visitedTrees = mutable.Set.empty[Tree]

    def exploreType(tpe: Type, pos: SourcePosition): Unit = {
      recordJar(jars, tpe.typeSymbol, pos)
      for
        paramList <- tpe.paramInfoss
        param <- paramList
      do
        exploreType(param, pos)
    }

    def fullyExploreTree(tree: Tree): Unit = {
      def visitNode(tree: Tree): Unit = {
        val shouldExamine = tree match {
          case tree: Select =>
            tree.symbol.name match {
              case NameKinds.DefaultGetterName(_, _) => false
              case _ => true
            }
          case _ => true
        }
        if !shouldExamine then return

        // Tree specific handliong
        tree match {
          case tree: TypeTree =>
            fullyExploreTree(tree.underlying)

          case Literal(Constant(tpe: Type)) => exploreType(tpe, tree.sourcePos)

          case Inlined(call, bindings, expansion) =>
            fullyExploreTree(call)
            bindings.foreach(fullyExploreTree)
            fullyExploreTree(expansion)

          case Import(qualifier, selectors) =>
            // Resolve named selectors so `import foo.bar.A` records A
            // as a direct dep even when A appears nowhere else. The
            // qualifier itself is handled by the RefTree branch below
            // when foreachSubTree visits it.
            val symbol = qualifier.symbol
            selectors.foreach { selector =>
              if selector.name != nme.WILDCARD && selector.rename != nme.WILDCARD then {
                val selected = symbol.info.member(selector.name).symbol
                recordJar(jars, selected, tree.sourcePos)
              }
            }
          // Record the file of the referenced symbol, in addition to
          // the file of `tree.tpe` handled below. The two diverge for
          // a Scala 3 `given` brought into scope by `import x.given`:
          // the AST contains `Ident(given_X)` whose `tpe` narrows to
          // the typeclass type, so `exploreType` only reaches the
          // typeclass's jar. The given's defining jar (often a
          // different dep) is reachable only via the symbol's
          // `associatedFile`.
          case _: RefTree =>
            recordJar(jars, tree.symbol, tree.sourcePos)
          case _ => // skip
        }

        if tree.symbol.exists then
          writtenAnnotations(tree.symbol).foreach(fullyExploreTree)
        // Generic tree traversal
        if tree.hasType then
          exploreType(tree.tpe, tree.sourcePos)
      }

      // handle possible cycles in macro expandees
      if (!visitedTrees.contains(tree)) {
        visitedTrees += tree
        tree.foreachSubTree(visitNode)
      }
    }

    ctx.run.units.foreach { unit =>
      fullyExploreTree(unit.tpdTree)
    }

    jars.toMap
  }

  /**
   * The jars of the types, objects and top-level definitions that the source
   * itself names. Unlike [[findUsedJars]], this leaves out what only the compiler
   * wrote: inferred types, implicit arguments and conversions, and inlined code.
   *
   * The units must come straight from the typer. Later phases replace the inlined calls.
   */
  def findNamedJars(units: List[CompilationUnit])(using Context): Map[AbstractFile, SourcePosition] = {
    val jars = mutable.Map.empty[AbstractFile, SourcePosition]

    // The compiler gives the trees that it adds an empty span.
    def isWritten(tree: Tree): Boolean = tree.span.exists && !tree.span.isZeroExtent

    def recordSymbol(symbol: Symbol, pos: SourcePosition): Unit =
      if symbol.exists && (symbol.isType || symbol.is(Flags.Module) || symbol.owner.isPackageObject) then
        recordJar(jars, symbol, pos)

    object named extends TreeTraverser {
      override def traverse(tree: Tree)(using Context): Unit = tree match {
        case Inlined(call, _, _) => traverse(call)
        case Import(qualifier, selectors) =>
          traverse(qualifier)
          selectors.foreach { selector =>
            selector.bound match {
              case untpd.TypedSplice(bound) => traverse(bound)
              case _ =>
            }
            if !selector.isWildcard then {
              for name <- List(selector.name.toTermName, selector.name.toTypeName) do
                recordSymbol(qualifier.tpe.member(name).symbol, selector.sourcePos)
            }
          }
        // The compiler only finds a top-level given when the source imports its package.
        case ref: RefTree if isWritten(ref) || ref.symbol.maybeOwner.isPackageObject =>
          // With inferred type arguments, only the type has the symbol.
          val symbol = if ref.isType && !ref.symbol.exists then ref.tpe.typeSymbol else ref.symbol
          recordSymbol(symbol, ref.sourcePos)
          traverseChildren(ref)
        case definition: MemberDef =>
          val symbol = definition.symbol
          // `derives TypeClass` becomes a given without the written name.
          if symbol.is(Flags.Given) && symbol.name.toString.startsWith("derived$") then
            recordSymbol(symbol.info.finalResultType.typeSymbol, definition.sourcePos)
          writtenAnnotations(symbol).foreach(traverse)
          traverseChildren(definition)
        case _ => traverseChildren(tree)
      }
    }

    units.filterNot(_.isJava).foreach(unit => named.traverse(unit.tpdTree))
    jars.toMap
  }
}
