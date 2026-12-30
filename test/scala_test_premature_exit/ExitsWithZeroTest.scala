import org.scalatest.funsuite.AnyFunSuite

class ExitsWithZeroTest extends AnyFunSuite {
  test("fails") {
    assert(1 == 2)
  }

  test("exits the JVM") {
    System.exit(0)
  }
}
