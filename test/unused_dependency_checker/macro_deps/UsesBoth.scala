package macrodeps.user

import macrodeps.lib.Lib
import macrodeps.macros.Macro

object UsesBoth {
  val direct: Int = Lib.value
  val evaluated: Int = Macro.evaluated
  val generated: Int = Macro.generated
}
