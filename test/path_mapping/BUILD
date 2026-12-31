load("@rules_shell//shell:sh_test.bzl", "sh_test")
load("//scala:scala.bzl", "scala_binary", "scala_library")
load("//test/expect_build_failure:expect_build_failure.bzl", "expect_build_success_test")
load(":worker_key_test.bzl", "worker_key_test")

scala_binary(
    name = "binary",
    srcs = ["Main.scala"],
    main_class = "scalarules.test.path_mapping.Main",
)

scala_library(
    name = "option_names_other_output_root",
    srcs = ["Main.scala"],
    scalacopts = ["-P:plugin:bazel-out/other/bin/file"],
    tags = ["manual"],
)

scala_library(
    name = "jvm_flag_names_output_root",
    srcs = ["Main.scala"],
    scalac_jvm_flags = ["-Dfile=bazel-out/other/bin/file"],
    tags = ["manual"],
)

genrule(
    name = "generated",
    srcs = ["Main.scala"],
    outs = ["Generated.scala"],
    cmd = "cp $< $@",
)

scala_library(
    name = "generated_source",
    srcs = ["Generated.scala"],
    tags = ["manual"],
)

_SCALA_VERSIONS = [
    "2.13.18",
    "3.3.9",
]

[
    scala_library(
        name = "library_" + version,
        srcs = ["Main.scala"],
        scala_version = version,
        tags = ["manual"],
    )
    for version in _SCALA_VERSIONS
]

[
    worker_key_test(
        name = "worker_key_%s_test" % version,
        scala_version = version,
        target_under_test = ":library_" + version,
    )
    for version in _SCALA_VERSIONS
]

# Needs a nested `bazel aquery`: a Starlark transition, and so an analysistest,
# cannot set an `--experimental_*` flag.
[
    sh_test(
        name = name,
        size = "large",
        srcs = ["path_mapping_test.sh"],
        args = args,
        data = ["//test/expect_build_failure:checkout"],
        tags = [
            "local",
            "no-release",
            "requires-network",
            "resources:nested_base0_lock:1",
            "resources:nested_bazel:1",
        ],
    )
    for name, args in {
        "deploy_jar_test": [
            "mapped",
            "ScalaDeployJar",
            "//test/path_mapping:binary",
        ],
        "scalac_test": [
            "mapped",
            "Scalac",
            "//test/path_mapping:binary",
        ],
        "scalac_semanticdb_test": [
            "mapped",
            "Scalac",
            "//test/path_mapping:binary",
            "--extra_toolchains=//test/semanticdb:semanticdb_nobundle_toolchain",
        ],
        "scalac_strict_deps_test": [
            "mapped",
            "Scalac",
            "//test/missing_direct_deps/internal_deps:unstamped_jar_dependent_on_some_java_provider",
            "--extra_toolchains=//test/toolchains:high_level_transitive_deps_strict_deps_error",
        ],
        "scalac_option_test": [
            "unmapped",
            "Scalac",
            "//test/path_mapping:option_names_other_output_root",
        ],
        "scalac_jvm_flag_test": [
            "unmapped",
            "Scalac",
            "//test/path_mapping:jvm_flag_names_output_root",
        ],
        "scalac_generated_source_test": [
            "unmapped",
            "Scalac",
            "//test/path_mapping:generated_source",
        ],
    }.items()
]

expect_build_success_test(
    name = "build_test",
    build_args = [
        "--experimental_output_paths=strip",
        "--extra_toolchains=//test/semanticdb:semanticdb_nobundle_toolchain",
        "--strategy=Javac=sandboxed",
    ],
    data = ["//test/expect_build_failure:checkout"],
    target = ":binary",
    target_compatible_with = select({
        "@platforms//os:windows": ["@platforms//:incompatible"],
        "//conditions:default": [],
    }),
    worker_sandboxing = True,
)
