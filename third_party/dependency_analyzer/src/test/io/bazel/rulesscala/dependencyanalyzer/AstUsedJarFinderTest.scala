package io.bazel.rulesscala.dependencyanalyzer

import java.nio.file.Files
import java.nio.file.Path
import io.bazel.rulesscala.io_utils.DeleteRecursively
import org.scalatest.funsuite._
import io.bazel.rulesscala.utils.JavaCompileUtil
import io.bazel.rulesscala.utils.TestUtil
import io.bazel.rulesscala.utils.TestUtil.DependencyAnalyzerTestParams

// NOTE: Some tests are version-dependent as some false positives
// cannot be fixed in older versions of Scala for various reasons.
// Hence make sure to look at any version checks to understand
// which versions do and don't support which cases.
class AstUsedJarFinderTest extends AnyFunSuite {
  private final val isScala3 = ScalaVersion.Current >= ScalaVersion("3.0.0")

  private def withSandbox(action: Sandbox => Unit): Unit = {
    val tmpDir = Files.createTempDirectory("dependency_analyzer_test_temp")
    try {
      action(new Sandbox(tmpDir))
    } finally {
      DeleteRecursively.run(tmpDir)
    }
  }

  private class Sandbox(tmpDir: Path) {
    def compileWithoutAnalyzer(
      code: String
    ): Unit = {
      val errors =
        TestUtil.runCompiler(
          code = code,
          extraClasspath = List(tmpDir.toString),
          outputPathOpt = Some(tmpDir)
        )
      assert(errors.isEmpty)
    }

    def compileJava(
      className: String,
      code: String
    ): Unit = {
      JavaCompileUtil.compile(
        tmpDir = tmpDir.toString,
        className = className,
        code = code
      )
    }

    private def verifyAndConvertDepToClass(dep: String): String = {
      val classPath = tmpDir.resolve(s"$dep.class")
      // Make sure the dep refers to a real file
      assert(classPath.toFile.isFile)
      classPath.toString
    }

    def checkStrictDepsErrorsReported(
      code: String,
      expectedStrictDeps: List[String],
      unreportedDeps: List[String] = List.empty,
      dependencyMode: String = "transitive"
    ): List[TestUtil.Diagnostic] = {
      val indirectDeps = expectedStrictDeps ++ unreportedDeps
      val errors =
        TestUtil.runCompiler(
          code = code,
          extraClasspath = List(tmpDir.toString),
          dependencyAnalyzerParamsOpt =
            Some(
              DependencyAnalyzerTestParams(
                indirectJars = indirectDeps.map(verifyAndConvertDepToClass),
                indirectTargets = indirectDeps,
                strictDeps = true,
                dependencyTrackingMethod = DependencyTrackingMethod.Ast,
                dependencyMode = dependencyMode
              )
            )
        )

      assert(errors.size == expectedStrictDeps.size, errors.map(_.msg).mkString("\n", "\n", ""))
      errors.foreach { err =>
        // We should be emitting errors with positions
        assert(err.pos.isDefined)
      }

      expectedStrictDeps.foreach { dep =>
        val expectedError = s"Target '$dep' is used but isn't explicitly declared, please add it to the deps"
        assert(errors.exists(_.msg.contains(expectedError)))
      }

      errors
    }

    def checkOnlyNamedReportedInTransitiveMode(
      code: String,
      named: List[String],
      notNamed: List[String]
    ): Unit = {
      checkStrictDepsErrorsReported(
        code = code,
        expectedStrictDeps = named,
        unreportedDeps = notNamed
      )
      checkStrictDepsErrorsReported(
        code = code,
        expectedStrictDeps = named ++ notNamed,
        dependencyMode = "plus-one"
      )
    }

    def checkUnusedDepsErrorReported(
      code: String,
      expectedUnusedDeps: List[String]
    ): Unit = {
      val errors =
        TestUtil.runCompiler(
          code = code,
          extraClasspath = List(tmpDir.toString),
          dependencyAnalyzerParamsOpt =
            Some(
              DependencyAnalyzerTestParams(
                directJars = expectedUnusedDeps.map(verifyAndConvertDepToClass),
                directTargets = expectedUnusedDeps,
                unusedDeps = true,
                dependencyTrackingMethod = DependencyTrackingMethod.Ast
              )
            )
        )

      assert(errors.size == expectedUnusedDeps.size)
      errors.foreach { err =>
        // As an unused dep we shouldn't include a position or anything like that
        assert(!err.pos.isDefined)
      }

      expectedUnusedDeps.foreach { dep =>
        val expectedError = s"Target '$dep' is specified as a dependency to ${TestUtil.defaultTarget} but isn't used, please remove it from the deps."
        assert(errors.exists(_.msg.contains(expectedError)))
      }
    }
  }

  /**
   * In a situation where B depends on A directly, ensure that the
   * dependency analyzer recognizes this fact.
   */
  private def checkDirectDependencyRecognized(
    aCode: String,
    bCode: String
  ): Unit = {
    withSandbox { sandbox =>
      sandbox.compileWithoutAnalyzer(aCode)
      sandbox.checkStrictDepsErrorsReported(
        code = bCode,
        expectedStrictDeps = List("A")
      )
    }
  }

  /**
   * In a situation where C depends on both A and B directly, ensure
   * that the dependency analyzer recognizes this fact.
   */
  private def checkDirectDependencyRecognized(
    aCode: String,
    bCode: String,
    cCode: String
  ): Unit = {
    withSandbox { sandbox =>
      sandbox.compileWithoutAnalyzer(aCode)
      sandbox.compileWithoutAnalyzer(bCode)
      sandbox.checkStrictDepsErrorsReported(
        code = cCode,
        expectedStrictDeps = List("A", "B")
      )
    }
  }

  /**
   * In a situation where C depends directly on B but not on A, ensure
   * that the dependency analyzer recognizes this fact.
   */
  private def checkIndirectDependencyDetected(
    aCode: String,
    bCode: String,
    cCode: String
  ): Unit = {
    withSandbox { sandbox =>
      sandbox.compileWithoutAnalyzer(aCode)
      sandbox.compileWithoutAnalyzer(bCode)
      sandbox.checkUnusedDepsErrorReported(
        code = cCode,
        expectedUnusedDeps = List("A")
      )
    }
  }

  /**
   * In a situation where B depends indirectly on A, ensure
   * that the dependency analyzer recognizes this fact.
   */
  private def checkIndirectDependencyDetected(
    aCode: String,
    bCode: String
  ): Unit = {
    withSandbox { sandbox =>
      sandbox.compileWithoutAnalyzer(aCode)
      sandbox.checkUnusedDepsErrorReported(
        code = bCode,
        expectedUnusedDeps = List("A")
      )
    }
  }

  test("simple composition in indirect") {
    checkIndirectDependencyDetected(
      aCode =
        """
          |class A
          |""".stripMargin,
      bCode =
        """
          |class B(a: A)
          |""".stripMargin,
      cCode =
        """
          |class C(b: B)
          |""".stripMargin
    )
  }

  test("method call argument is direct") {
    checkDirectDependencyRecognized(
      aCode =
        """
          |class A
          |""".stripMargin,
      bCode =
        """
          |class B {
          |  def foo(a: A = new A()): Unit = {}
          |}
          |""".stripMargin,
      cCode =
        """
          |class C {
          |  def bar(): Unit = {
          |    new B().foo(new A())
          |  }
          |}
          |""".stripMargin
    )
  }

  test("class ctor arg type parameter is direct") {
    checkDirectDependencyRecognized(
      aCode =
        s"""
           |class A(
           |)
           |""".stripMargin,
      bCode =
        s"""
           |class B(
           |  a: Option[A]
           |)
           |""".stripMargin
    )
  }

  test("class static annotation is direct") {
    checkDirectDependencyRecognized(
      aCode =
        s"""
           |class A(
           |) extends scala.annotation.StaticAnnotation
           |""".stripMargin,
      bCode =
        s"""
           |@A
           |class B(
           |)
           |""".stripMargin
    )
  }

  test("class annotation is direct") {
    checkDirectDependencyRecognized(
      aCode =
        s"""
           |class A(
           |) extends scala.annotation.Annotation
           |""".stripMargin,
      bCode =
        s"""
           |@A
           |class B(
           |)
           |""".stripMargin
    )
  }

  test("method annotation is direct") {
    checkDirectDependencyRecognized(
      aCode =
        s"""
           |class A(
           |) extends scala.annotation.Annotation
           |""".stripMargin,
      bCode =
        s"""
           |class B {
           |  @A
           |  def foo(): Unit = {
           |  }
           |}
           |""".stripMargin
    )
  }

  test("static annotation of inherited class is indirect") {
    checkIndirectDependencyDetected(
      aCode = "class A extends scala.annotation.StaticAnnotation",
      bCode = "@A class B",
      cCode = "class C extends B"
    )
  }

  test("class type parameter bound is direct") {
    checkDirectDependencyRecognized(
      aCode =
        s"""
           |class A(
           |)
           |""".stripMargin,
      bCode =
        s"""
           |class B[T <: A](
           |)
           |""".stripMargin
    )
  }

  test("classOf is direct") {
    checkDirectDependencyRecognized(
      aCode =
        s"""
           |class A(
           |)
           |""".stripMargin,
      bCode =
        s"""
           |class B(
           |) {
           |  val x: Class[_] = classOf[A]
           |}
           |""".stripMargin
    )
  }

  test("classOf in class annotation is direct") {
    checkDirectDependencyRecognized(
      aCode = "class A",
      bCode = "class B(a: Any) extends scala.annotation.Annotation",
      cCode =
        s"""
           |@B(classOf[A])
           |class C
           |""".stripMargin
    )
  }

  test("inlined literal is direct") {
    // Note: For a constant to be inlined
    // - it must not have a type declaration such as `: Int`.
    //   (this appears to be the case in practice at least)
    //   (is this documented anywhere???)
    // - some claim it must start with a capital letter, though
    //   this does not seem to be the case. Nevertheless we do that
    //    anyways.
    //
    // Hence it is possible that as newer versions of scala
    // are released then this test may need to be updated to
    // conform to changing requirements of what is inlined.

    // Note that in versions of scala < 2.12.4 we cannot detect
    // such a situation. Hence we will have a false positive here
    // for those older versions, which we verify in test.

    val aCode =
      s"""
         |object A {
         |  final val Inlined = 123
         |}
         |""".stripMargin
    val bCode =
      s"""
         |object B {
         |  val d: Int = A.Inlined
         |}
         |""".stripMargin

    if (ScalaVersion.Current >= ScalaVersion("2.12.4")) {
      checkDirectDependencyRecognized(aCode = aCode, bCode = bCode)
    } else {
      checkIndirectDependencyDetected(aCode = aCode, bCode = bCode)
    }
  }

  test("unspecified default argument type is indirect") {
    checkIndirectDependencyDetected(
      aCode = "class A",
      bCode = "class B(a: A = new A())",
      cCode =
        s"""
           |class C {
           |  new B()
           |}
           |""".stripMargin
    )
  }

  test("macro is direct") {
    val macroCode = if (isScala3)
      """
        |import scala.quoted.*
        |
        |object A:
        |  inline def foo(): Unit = ${ fooImpl }
        |  def fooImpl(using Quotes): Expr[Unit] = {
        |    import quotes.reflect.*
        |    '{ () }
        |  }
        |""".stripMargin
    else
      """
        |import scala.language.experimental.macros
        |import scala.reflect.macros.blackbox.Context
        |
        |object A {
        |  def foo(): Unit = macro fooImpl
        |  def fooImpl(
        |    c: Context
        |  )(): c.universe.Tree = {
        |    import c.universe._
        |    q""
        |  }
        |}
        |""".stripMargin

    checkDirectDependencyRecognized(
      aCode = macroCode,
      bCode =
        """
          |object B {
          |  A.foo()
          |}
          |""".stripMargin
    )
  }


  test("imports are complicated") {
    // This test documents the behavior of imports as is currently.
    // Ideally all imports would be direct dependencies. However there
    // are complications. The main one being that the scala AST treats
    // imports as (expr, selectors) where in e.g. `import a.b.{c, d}`
    // expr=`a.b` and selectors=[c, d]. (Note selectors are always formed
    // from the last part of the import).
    // And only the expr part has type information attached. In order
    // to gather type information from the selector, we would need to
    // do some resolution of types, which is possible but probably complex.
    // Note also that fixing this is probably less of a priority, as
    // people who want to check unused deps generally also want to check
    // unused imports, so they wouldn't run into these problems in the
    // first place.

    def testImport(importString: String, isDirect: Boolean): Unit = {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          s"""
             |package foo.bar
             |
             |object A { val i: Int = 0 }
             |""".stripMargin
        )

        val bCode =
          s"""
             |import $importString
             |
             |class B
             |""".stripMargin
        val dep = "foo/bar/A"

        if (isDirect) {
          sandbox.checkStrictDepsErrorsReported(
            code = bCode,
            expectedStrictDeps = List(dep)
          )
        } else {
          sandbox.checkUnusedDepsErrorReported(
            code = bCode,
            expectedUnusedDeps = List(dep)
          )
        }
      }
    }

    // In this case, expr=foo.bar.A and selectors=[i], so looking at expr does
    // give us a type.
    testImport("foo.bar.A.i", isDirect = true)

    // In this case expr=foo.bar and selectors=[A], so we should check if selector contains a member that corresponds with A.
    // The check is implemented for Scala 3, but not for Scala 2 yet expr does not have
    testImport("foo.bar.A", isDirect = isScala3)

    // In this case expr=foo and selectors=[bar], so expr does not have
    // a type which corresponds with A.
    testImport("foo.bar", isDirect = false)

    // In this case expr=foo.bar and selectors=[_], so expr does not have
    // a type which corresponds with A.
    testImport("foo.bar._", isDirect = false)

    // In this case expr=foo.bar.A and selectors=[_]. The qualifier
    // expression references A directly, and the RefTree branch in
    // visitNode records A's defining file as part of normal subtree
    // traversal.
    testImport("foo.bar.A._", isDirect = true)
  }

  test("java interface method argument is direct") {
    withSandbox { sandbox =>
      sandbox.compileJava(
        className = "B",
        code = "public interface B { }"
      )
      sandbox.checkStrictDepsErrorsReported(
        """
          |class C {
          |  def foo(x: B): Unit = {}
          |}
          |""".stripMargin,
        expectedStrictDeps = List("B")
      )
    }
  }

  test("java interface field and method is direct") {
    withSandbox { sandbox =>
      sandbox.compileJava(
        className = "A",
        code = "public interface A { int a = 42; }"
      )
      val bCode =
        """
          |class B {
          |  def foo(x: A): Unit = {}
          |  val b = A.a
          |}
          |""".stripMargin

      // Unlike other tests, this one includes both access to an inlined
      // variable and taking the class A as an argument. In theory,
      // this test should work for all supported versions just like
      // test `java interface method argument is direct` since they
      // both have a method taking A as an argument.
      //
      // However, it does not work for all versions. It is unclear why but
      // presumably there were various compiler improvements.
      if (ScalaVersion.Current >= ScalaVersion("2.12.0")) {
        sandbox.checkStrictDepsErrorsReported(
          bCode,
          expectedStrictDeps = List("A")
        )
      } else {
        sandbox.checkUnusedDepsErrorReported(
          bCode,
          expectedUnusedDeps = List("A")
        )
      }
    }
  }

  test("java interface field is direct") {
    withSandbox { sandbox =>
      sandbox.compileJava(
        className = "A",
        code = "public interface A { int a = 42; }"
      )
      val bCode =
        """
          |class B {
          |  val b = A.a
          |}
          |""".stripMargin
      if (ScalaVersion.Current >= ScalaVersion("2.12.4")) {
        sandbox.checkStrictDepsErrorsReported(
          bCode,
          expectedStrictDeps = List("A")
        )
      } else {
        sandbox.checkUnusedDepsErrorReported(
          bCode,
          expectedUnusedDeps = List("A")
        )
      }
    }
  }

  test("classOf in class Java annotation is direct") {
    withSandbox { sandbox =>
      sandbox.compileJava(
        className = "Category",
        code =
          s"""
             |public @interface Category {
             |    Class<?> value();
             |}
             |""".stripMargin
      )
      sandbox.compileWithoutAnalyzer("class UnitTests")
      sandbox.checkStrictDepsErrorsReported(
        """
          |@Category(classOf[UnitTests])
          |class C
          |""".stripMargin,
        expectedStrictDeps = List("UnitTests", "Category")
      )
    }
  }

  // Asserts that an implicit val resolved from a wildcard import is
  // recognized as a use of the providing object's jar in Scala 2.
  // Scala 2's typer expands the resolved implicit to a fully qualified
  // Select chain (`implicits.pkg.TCInstances.intTC` in the typed AST),
  // so the analyzer reaches the providing object via the standard
  // tree.tpe path. If a future typer change starts producing a bare
  // `Ident(intTC)` instead, this test fails and the Scala 2 analyzer
  // would need the same RefTree-based handling that
  // dependencyanalyzer3/AstUsedJarFinder.scala has.
  if (!isScala3) {
    test("wildcard implicit import and implicit usage is direct (Scala 2)") {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package implicits.pkg
            |
            |class TC[T]
            |
            |object TCInstances {
            |  implicit val intTC: TC[Int] = new TC[Int]
            |}
            |""".stripMargin
        )

        val bCode =
          """
            |import implicits.pkg.TCInstances._
            |
            |object B {
            |  def needsTC[T](implicit tc: implicits.pkg.TC[T]): implicits.pkg.TC[T] = tc
            |  val tc: implicits.pkg.TC[Int] = needsTC[Int]
            |}
            |""".stripMargin

        sandbox.checkStrictDepsErrorsReported(
          code = bCode,
          expectedStrictDeps = List("implicits/pkg/TCInstances", "implicits/pkg/TC")
        )
      }
    }
  }

  // Tests for Scala 3 `given` imports. See AstUsedJarFinder.scala for
  // why these references are tracked through the symbol path rather
  // than the type path.
  if (isScala3) {
    // Scala 3 puts top-level definitions in a synthetic `<source>$package`
    // object, where `<source>` is the source file's base name. TestUtil
    // names the first compilation unit `scala_compiler_util_run_code.scala`,
    // so top-level givens end up in `scala_compiler_util_run_code$package`.
    val tlPackageObject = "scala_compiler_util_run_code$package"

    test("package-level given import is direct (Scala 3)") {
      // A top-level `given` brought into scope by `import pkg.given`
      // and used through an implicit summon counts as a direct use of
      // the package's jar. The RefTree arm in AstUsedJarFinder is what
      // reaches that jar; the type path on its own only sees the
      // typeclass.
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.tlpkg
            |
            |class TC[T]
            |""".stripMargin
        )
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.tlinst
            |
            |given givens.tlpkg.TC[Int] = new givens.tlpkg.TC[Int]
            |""".stripMargin
        )

        val bCode =
          """
            |import givens.tlinst.given
            |
            |object B:
            |  val tc: givens.tlpkg.TC[Int] = summon[givens.tlpkg.TC[Int]]
            |""".stripMargin

        sandbox.checkStrictDepsErrorsReported(
          code = bCode,
          expectedStrictDeps = List(s"givens/tlinst/$tlPackageObject", "givens/tlpkg/TC")
        )
      }
    }

    test("object-level given import is direct (Scala 3)") {
      // Importing givens from an object also marks the object's jar
      // as direct. The import qualifier is a Select whose
      // tpe.typeSymbol unwraps to the module class, so the type path
      // alone is sufficient here.
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.pkg
            |
            |class TC[T]
            |
            |object TCInstances:
            |  given TC[Int] = new TC[Int]
            |""".stripMargin
        )

        val bCode =
          """
            |import givens.pkg.TCInstances.given
            |
            |object B:
            |  val tc: givens.pkg.TC[Int] = summon[givens.pkg.TC[Int]]
            |""".stripMargin

        sandbox.checkStrictDepsErrorsReported(
          code = bCode,
          expectedStrictDeps = List("givens/pkg/TCInstances", "givens/pkg/TC")
        )
      }
    }

    test("package-level given import without usage is flagged as unused (Scala 3)") {
      // `import pkg.given` from a package with no actual implicit
      // resolution does not count as a use of pkg's jar: removing the
      // dep would not break compilation, since implicit search never
      // resolves any given from it. The qualifier is a package with no
      // associated file, and the body has no `Ident(given_X)` for the
      // RefTree arm to record, so neither path marks the dep as used.
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.tlpkg2
            |
            |class TC[T]
            |""".stripMargin
        )
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.tlinst2
            |
            |given givens.tlpkg2.TC[Int] = new givens.tlpkg2.TC[Int]
            |""".stripMargin
        )

        val bCode =
          """
            |import givens.tlinst2.given
            |
            |class B
            |""".stripMargin

        sandbox.checkUnusedDepsErrorReported(
          code = bCode,
          expectedUnusedDeps = List(s"givens/tlinst2/$tlPackageObject")
        )
      }
    }

    test("by-type given import from a package is direct (Scala 3)") {
      // `import pkg.{given TC[Int]}` is the by-type form of given
      // import. The selector is still a GivenSelector (with a `bound`
      // Tree), the qualifier is still a package, and the body
      // references the given via Ident, so the same RefTree path
      // applies as for the wildcard `.given` form.
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.bytype
            |
            |class TC[T]
            |""".stripMargin
        )
        sandbox.compileWithoutAnalyzer(
          """
            |package givens.bytypeinst
            |
            |given givens.bytype.TC[Int] = new givens.bytype.TC[Int]
            |""".stripMargin
        )

        val bCode =
          """
            |import givens.bytypeinst.{given givens.bytype.TC[Int]}
            |
            |object B:
            |  val tc: givens.bytype.TC[Int] = summon[givens.bytype.TC[Int]]
            |""".stripMargin

        sandbox.checkStrictDepsErrorsReported(
          code = bCode,
          expectedStrictDeps = List(
            s"givens/bytypeinst/$tlPackageObject",
            "givens/bytype/TC"
          )
        )
      }
    }
  }

  if (!isScala3) {
    test("strict deps ignore what the source does not name in transitive mode only") {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |import scala.language.experimental.macros
            |import scala.reflect.macros.blackbox.Context
            |
            |class InferredType
            |class CalledType { def one: Int = 1 }
            |class ImplicitArgument
            |object ImplicitArgument { implicit val argument: ImplicitArgument = new ImplicitArgument }
            |class ImplicitView { def viewed: Int = 1 }
            |object MacroExpansion { def one: Int = 1 }
            |class SuperclassOfTrait(i: Int = 1)
            |
            |trait Trait extends SuperclassOfTrait
            |class Library
            |object Library {
            |  implicit def toView(library: Library): ImplicitView = new ImplicitView
            |  def inferred: InferredType = new InferredType
            |  def called: CalledType = new CalledType
            |  def needsArgument(implicit argument: ImplicitArgument): Int = 1
            |  def expand(): Int = macro expandImpl
            |  def expandImpl(c: Context)(): c.universe.Tree = {
            |    import c.universe._
            |    q"MacroExpansion.one"
            |  }
            |}
            |""".stripMargin
        )
        val code =
          """
            |class User {
            |  val inferred = Library.inferred
            |  val called: Int = Library.called.one
            |  val argument: Int = Library.needsArgument
            |  val viewed: Int = (new Library).viewed
            |  val expanded: Int = Library.expand()
            |  val anonymous = new Trait {}
            |}
            |class ClassUser extends Trait
            |object ObjectUser extends Trait
            |trait TraitUser extends Trait
            |case class CaseClassUser(i: Int) extends Trait
            |""".stripMargin
        val named = List("Library", "Trait")
        val notNamed = List(
          "InferredType",
          "CalledType",
          "ImplicitArgument",
          "ImplicitView",
          "MacroExpansion",
          "SuperclassOfTrait"
        )

        sandbox.checkOnlyNamedReportedInTransitiveMode(code, named, notNamed)
      }
    }

    test("strict deps include what the source names next to compiler generated code") {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |import scala.language.experimental.macros
            |import scala.reflect.macros.blackbox.Context
            |
            |class DeclaredType
            |class ExplicitArgument
            |object ExplicitArgument { implicit val argument: ExplicitArgument = new ExplicitArgument }
            |object MacroArgument { def one: Int = 1 }
            |class ClassParent[T](t: T)
            |class ObjectParent[T](t: T)
            |class CaseClassParent[T](t: T)
            |class AnonymousParent[T](t: T)
            |class ParentBeforeTrait[T](t: T)
            |
            |trait Trait extends ParentBeforeTrait[Int]
            |object Library {
            |  def declared: DeclaredType = new DeclaredType
            |  def needsArgument(implicit argument: ExplicitArgument): Int = 1
            |  def same(i: Int): Int = macro sameImpl
            |  def sameImpl(c: Context)(i: c.universe.Tree): c.universe.Tree = i
            |}
            |""".stripMargin
        )
        // The type arguments of the parents are inferred.
        sandbox.checkStrictDepsErrorsReported(
          code =
            """
              |class User {
              |  val declared: DeclaredType = Library.declared
              |  val argument: Int = Library.needsArgument(ExplicitArgument.argument)
              |  val expanded: Int = Library.same(MacroArgument.one)
              |  val anonymous = new AnonymousParent(1) {}
              |}
              |class ClassUser extends ClassParent(1)
              |object ObjectUser extends ObjectParent(1)
              |case class CaseClassUser(i: Int) extends CaseClassParent(i)
              |class TraitUser(i: Int) extends ParentBeforeTrait(i) with Trait
              |""".stripMargin,
          expectedStrictDeps = List(
            "Library",
            "Trait",
            "DeclaredType",
            "ExplicitArgument",
            "MacroArgument",
            "ClassParent",
            "ObjectParent",
            "CaseClassParent",
            "AnonymousParent",
            "ParentBeforeTrait"
          )
        )
      }
    }

    test("strict deps include the names that scalac moves out of the typed tree") {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package library
            |
            |class Bound
            |class MethodResult
            |class LambdaResult[A, B]
            |class LambdaArgument
            |object Singleton
            |class Annotation(name: String, value: Class[_]) extends scala.annotation.StaticAnnotation
            |class AnnotationArgument
            |class InferredAnnotation[T](value: T) extends scala.annotation.StaticAnnotation
            |class EmptyListElement
            |class ValueType
            |object Values { val value: ValueType = new ValueType }
            |""".stripMargin
        )
        sandbox.checkStrictDepsErrorsReported(
          code =
            """
              |import library._
              |
              |@Annotation(value = classOf[AnnotationArgument], name = "")
              |@InferredAnnotation(Values.value)
              |class User {
              |  def bound(value: Class[_ <: Bound]): Int = 1
              |  def refinement(value: { def method(i: Int): MethodResult }): Int = 1
              |  def higherKinded[F[_]]: Int = 1
              |  def lambda: Int = higherKinded[({ type L[X] = LambdaResult[Int, X] })#L]
              |  def applied(value: ({ type L[X] = Either[Int, X] })#L[library.LambdaArgument]): Int = 1
              |  def singleton(value: Singleton.type): Int = 1
              |  def value(value: { def method: Values.value.type }): Int = 1
              |  def emptyList: Any = List[EmptyListElement]()
              |}
              |""".stripMargin,
          expectedStrictDeps = List(
            "library/Bound",
            "library/MethodResult",
            "library/LambdaResult",
            "library/LambdaArgument",
            "library/Singleton",
            "library/Annotation",
            "library/AnnotationArgument",
            "library/InferredAnnotation",
            "library/EmptyListElement"
          ),
          unreportedDeps = List("library/ValueType")
        )
      }
    }
  }

  if (isScala3) {
    test("strict deps ignore what the source does not name in transitive mode only (Scala 3)") {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |import scala.language.implicitConversions
            |import scala.quoted.*
            |
            |class InferredType
            |class InferredArgument
            |class CalledType { def one: Int = 1 }
            |class ImplicitArgument
            |object ImplicitArgument { given ImplicitArgument = new ImplicitArgument }
            |class DerivedArgument
            |object DerivedArgument { given derived: DerivedArgument = new DerivedArgument }
            |class ImplicitView { def viewed: Int = 1 }
            |class ExtendedType
            |object ExtendedType { extension (value: ExtendedType) def extended: Int = 1 }
            |object InlineExpansion { def one: Int = 1 }
            |object TransparentExpansion { def one: Int = 1 }
            |object MacroExpansion { def one: Int = 1 }
            |class SuperclassOfTrait(i: Int = 1)
            |
            |trait Trait extends SuperclassOfTrait
            |class Library
            |object Library {
            |  given Conversion[Library, ImplicitView] = _ => new ImplicitView
            |  def inferred: InferredType = new InferredType
            |  def list: List[InferredArgument] = Nil
            |  def called: CalledType = new CalledType
            |  def extendedValue: ExtendedType = new ExtendedType
            |  def needsArgument(using ImplicitArgument, DerivedArgument): Int = 1
            |  inline def inlined(): Int = InlineExpansion.one
            |  transparent inline def transparentInlined(): Int = TransparentExpansion.one
            |  inline def expand(): Int = ${ expandImpl }
            |  def expandImpl(using Quotes): Expr[Int] = '{ MacroExpansion.one }
            |}
            |""".stripMargin
        )
        val code =
          """
            |class User {
            |  val inferred = Library.inferred
            |  val list = Library.list.map(identity)
            |  val called: Int = Library.called.one
            |  val extended: Int = Library.extendedValue.extended
            |  val argument: Int = Library.needsArgument
            |  val viewed: Int = (new Library).viewed
            |  val inlined: Int = Library.inlined()
            |  val transparentInlined: Int = Library.transparentInlined()
            |  val expanded: Int = Library.expand()
            |  val anonymous = new Trait {}
            |}
            |class ClassUser extends Trait
            |object ObjectUser extends Trait
            |case class CaseClassUser(i: Int) extends Trait
            |""".stripMargin
        val named = List("Library", "Trait")
        val notNamed = List(
          "InferredType",
          "InferredArgument",
          "CalledType",
          "ExtendedType",
          "ImplicitArgument",
          "DerivedArgument",
          "ImplicitView",
          "InlineExpansion",
          "TransparentExpansion",
          "MacroExpansion",
          "SuperclassOfTrait"
        )

        sandbox.checkOnlyNamedReportedInTransitiveMode(code, named, notNamed)
      }
    }

    test("strict deps include what the source names (Scala 3)") {
      withSandbox { sandbox =>
        sandbox.compileWithoutAnalyzer(
          """
            |package library
            |
            |import scala.quoted.*
            |
            |class DeclaredType
            |class ExplicitArgument
            |object ExplicitArgument { given argument: ExplicitArgument = new ExplicitArgument }
            |object InlineArgument { def one: Int = 1 }
            |object TransparentArgument { def one: Int = 1 }
            |object MacroArgument { def one: Int = 1 }
            |class Created(i: Int)
            |class ClassParent[T](t: T)
            |class AnonymousParent[T](t: T)
            |class EnumParent
            |trait EnumTrait
            |trait TraitParent[T](t: T)
            |class Bound
            |class MethodResult
            |class LambdaResult[A, B]
            |class UnionMember
            |class ContextBound[T]
            |class Derived[T]
            |object Derived { def derived[T]: Derived[T] = new Derived[T] }
            |object Singleton
            |class Pattern
            |object Extractor { def unapply(i: Int): Option[Int] = Some(i) }
            |object Exported { def exported: Int = 1 }
            |class Annotation(value: Class[?]) extends scala.annotation.StaticAnnotation
            |class AnnotationArgument
            |class GivenType
            |class ImportedClass
            |class ValueType
            |object Values {
            |  val value: ValueType = new ValueType
            |  given GivenType = new GivenType
            |}
            |
            |object Library {
            |  def needsGiven(using GivenType): Int = 1
            |  def declared: DeclaredType = new DeclaredType
            |  def needsArgument(using ExplicitArgument): Int = 1
            |  inline def inlined(inline i: Int): Int = 1
            |  transparent inline def transparentInlined(i: Int): Int = i
            |  inline def expand(inline i: Int): Int = ${ expandImpl('i) }
            |  def expandImpl(i: Expr[Int])(using Quotes): Expr[Int] = '{ 1 }
            |}
            |""".stripMargin
        )
        sandbox.checkStrictDepsErrorsReported(
          code =
            """
              |import library.*
              |import library.ImportedClass
              |import library.Values.{given GivenType}
              |
              |@Annotation(classOf[AnnotationArgument])
              |class User {
              |  val declared: DeclaredType = Library.declared
              |  val argument: Int = Library.needsArgument(using ExplicitArgument.argument)
              |  val importedGiven: Int = Library.needsGiven
              |  val inlined: Int = Library.inlined(InlineArgument.one)
              |  val transparentInlined: Int = Library.transparentInlined(TransparentArgument.one)
              |  val expanded: Int = Library.expand(MacroArgument.one)
              |  val created = Created(1)
              |  val anonymous = new AnonymousParent(1) with TraitParent(1) {}
              |  def bound(value: Class[? <: Bound]): Int = 1
              |  def refinement(value: { def method(i: Int): MethodResult }): Int = 1
              |  type Lambda = [X] =>> LambdaResult[Int, X]
              |  def union(value: Int | UnionMember): Int = 1
              |  def contextBound[T: ContextBound]: Int = 1
              |  def singleton(value: Singleton.type): Int = 1
              |  def value(value: { def method: Values.value.type }): Int = 1
              |  def pattern(value: Any): Int = value match {
              |    case _: Pattern   => 1
              |    case Extractor(i) => i
              |  }
              |  export Exported.exported
              |}
              |class ClassUser extends ClassParent(1)
              |case class DerivedUser(i: Int) derives Derived
              |enum EnumUser extends EnumParent {
              |  case One extends EnumUser with EnumTrait
              |}
              |""".stripMargin,
          expectedStrictDeps = List(
            "Library",
            "DeclaredType",
            "ExplicitArgument",
            "InlineArgument",
            "TransparentArgument",
            "MacroArgument",
            "Created",
            "ClassParent",
            "AnonymousParent",
            "TraitParent",
            "EnumParent",
            "EnumTrait",
            "Bound",
            "MethodResult",
            "LambdaResult",
            "UnionMember",
            "ContextBound",
            "Derived",
            "Singleton",
            "Pattern",
            "Extractor",
            "Exported",
            "Annotation",
            "AnnotationArgument",
            "GivenType",
            "ImportedClass",
            "Values"
          ).map("library/" + _),
          unreportedDeps = List("library/ValueType")
        )
      }
    }
  }

  test("position of strict deps error is correct") {
    // While we do ensure that generally strict deps errors have
    // a position in the other tests, here we make sure that that
    // position is correctly computed.
    withSandbox { sandbox =>
      sandbox.compileWithoutAnalyzer("class A")
      val errors =
        sandbox.checkStrictDepsErrorsReported(
          "class B(a: A)",
          expectedStrictDeps = List("A")
        )
      assert(errors.size == 1)
      val pos = errors.head.pos
      if (isScala3) {
        // Positions are 0-indexed and better computed
        assert(pos.line == 0)
        assert(pos.column == 11)
      } else {
        assert(pos.line == 1)
        assert(pos.column == 12)

      }
    }
  }
}
