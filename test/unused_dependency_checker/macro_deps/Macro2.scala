package macrodeps.macros

import macrodeps.lib.Lib
import scala.language.experimental.macros
import scala.reflect.macros.blackbox

object Macro {
  def evaluated: Int = macro evaluatedImpl
  def generated: Int = macro generatedImpl

  def evaluatedImpl(c: blackbox.Context): c.Expr[Int] = {
    import c.universe._
    c.Expr[Int](Literal(Constant(Lib.value + 41)))
  }

  def generatedImpl(c: blackbox.Context): c.Expr[Int] = {
    import c.universe._
    c.Expr[Int](q"_root_.macrodeps.lib.Lib.value + 41")
  }
}
