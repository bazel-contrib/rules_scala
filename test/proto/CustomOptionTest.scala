package test.proto

import com.google.protobuf.descriptor.FieldOptions
import org.scalatest.flatspec.AnyFlatSpec
import test.proto.custom_option.MessageWithCustomOption

class CustomOptionTest extends AnyFlatSpec {
  "a message with a custom option" should "print its fields" in {
    val message = MessageWithCustomOption(
      name = Some("example"),
      fieldOptions = Some(FieldOptions(deprecated = Some(true)))
    )

    assert(message.toProtoString.contains("example"))
  }
}
