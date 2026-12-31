package macrodeps.macros

import macrodeps.lib.Lib
import scala.quoted.*

object Macro {
  inline def evaluated: Int = ${ evaluatedImpl }
  inline def generated: Int = ${ generatedImpl }

  def evaluatedImpl(using Quotes): Expr[Int] = Expr(Lib.value + 41)

  def generatedImpl(using Quotes): Expr[Int] = '{ Lib.value + 41 }
}
