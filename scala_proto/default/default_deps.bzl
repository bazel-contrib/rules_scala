# These are the compile/runtime dependencies needed for scalapb compilation
# and grpc compile/runtime.
#
# In a complex environment you may want to update the toolchain to not refer to
# these anymore If you are using a resolver (like bazel-deps) that can export
# compile + runtime jar paths for you, then you should only need much shorter
# dependency lists. This needs to be the unrolled transitive path to be used
# without such a facility.

load("@rules_scala_config//:config.bzl", "SCALA_VERSION")
load("//scala:scala_cross_version.bzl", "repositories")

_DEFAULT_DEP_PROVIDER_FORMAT = (
    "@rules_scala_toolchains//scala_proto:scalapb_%s_deps_provider"
)

def scala_proto_deps_providers(
        compile = _DEFAULT_DEP_PROVIDER_FORMAT % "compile",
        worker = _DEFAULT_DEP_PROVIDER_FORMAT % "worker"):
    return [compile, worker]

DEFAULT_SCALAPB_COMPILE_DEPS = [
    Label("//scala/private/toolchain_deps:scala_library_classpath"),
    "@com_google_protobuf//:protobuf_java",
    "@com_lihaoyi_fastparse",
    "@scala_proto_rules_scalapb_lenses",
    "@scala_proto_rules_scalapb_runtime",
]

DEFAULT_SCALAPB_GRPC_DEPS = [
    "@io_bazel_rules_scala_guava",
    "@org_jspecify_jspecify",
    "@scala_proto_rules_disruptor",
    "@scala_proto_rules_grpc_api",
    "@scala_proto_rules_grpc_context",
    "@scala_proto_rules_grpc_core",
    "@scala_proto_rules_grpc_netty",
    "@scala_proto_rules_grpc_protobuf",
    "@scala_proto_rules_grpc_stub",
    "@scala_proto_rules_instrumentation_api",
    "@scala_proto_rules_netty_buffer",
    "@scala_proto_rules_netty_codec_base",
    "@scala_proto_rules_netty_codec_compression",
    "@scala_proto_rules_netty_codec_http",
    "@scala_proto_rules_netty_codec_http2",
    "@scala_proto_rules_netty_codec_socks",
    "@scala_proto_rules_netty_common",
    "@scala_proto_rules_netty_handler",
    "@scala_proto_rules_netty_handler_proxy",
    "@scala_proto_rules_netty_resolver",
    "@scala_proto_rules_netty_transport",
    "@scala_proto_rules_opencensus_api",
    "@scala_proto_rules_opencensus_contrib_grpc_metrics",
    "@scala_proto_rules_opencensus_impl",
    "@scala_proto_rules_opencensus_impl_core",
    "@scala_proto_rules_perfmark_api",
    "@scala_proto_rules_scalapb_runtime_grpc",
]

def scalapb_worker_deps(
        protobuf_java = Label("@rules_scala_toolchains//scala_proto:protobuf_java")):
    """Returns the dependencies of the ScalaPB worker.

    Args:
        protobuf_java: the `protobuf_java` target from the toolchains
            repository. Set it if `scala_toolchains` has a custom `name`.
    """
    return [
        protobuf_java,
        "@scala_proto_rules_scalapb_compilerplugin",
        "@scala_proto_rules_scalapb_protoc_bridge",
    ] + repositories(SCALA_VERSION, [
        "@scala_proto_rules_scalapb_protoc_gen",
    ])

DEFAULT_SCALAPB_WORKER_DEPS = scalapb_worker_deps()
