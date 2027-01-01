package test.proto.custom_generator

import com.google.protobuf.compiler.PluginProtos.CodeGeneratorResponse
import protocbridge.ProtocCodeGenerator

object EmptyGenerator extends ProtocCodeGenerator {
  override def run(request: Array[Byte]): Array[Byte] =
    CodeGeneratorResponse.getDefaultInstance.toByteArray
}
