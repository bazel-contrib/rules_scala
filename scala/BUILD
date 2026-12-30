load("@rules_java//java:defs.bzl", "java_import", "java_library")
load("@rules_scala_config//:config.bzl", "SCALA_VERSION")
load("//scala:scala_cross_version.bzl", "version_suffix")
load("//scala:scala_toolchain.bzl", "scala_toolchain")
load("//scala/private:bzl_library.bzl", "bzl_libraries")

# For //test/semanticdb, whose tests build a fixture using this provider;
# listing it in those tests' `data` re-keys the tests when its fields change.
exports_files(["semanticdb_provider.bzl"])

# For tests that run a nested module through these files, such as
# //test/cross_build_test and //test/toolchains/scala_disabled. When a test
# lists them in `data`, a change to them runs the test again.
exports_files([
    "scala_maven_import_external.bzl",
    "toolchains.bzl",
    "toolchains_repo.bzl",
])

toolchain_type(
    name = "toolchain_type",
    visibility = ["//visibility:public"],
)

# Alias for backward compatibility
alias(
    name = "default_toolchain",
    actual = (
        "@rules_scala_toolchains//scala:toolchain" +
        version_suffix(SCALA_VERSION)
    ),
)

scala_toolchain(
    name = "unused_dependency_checker_error_toolchain_impl",
    dependency_tracking_method = "ast-plus",
    unused_dependency_checker_mode = "error",
)

scala_toolchain(
    name = "minimal_direct_source_deps_impl",
    dependency_mode = "plus-one",
    dependency_tracking_method = "ast",
    # Exclude the shadowing test package from strict-deps to allow classpath-order coverage without disabling strict-deps globally in CI runs.
    dependency_tracking_strict_deps_patterns = [
        "",  # keep default include
        "-//test/src/main/scala/scalarules/test/java_classpath_order",
    ],
    strict_deps_mode = "error",
    unused_dependency_checker_mode = "error",
)

[
    toolchain(
        name = tc,
        toolchain = tc + "_impl",
        toolchain_type = "//scala:toolchain_type",
        visibility = ["//visibility:public"],
    )
    for tc in [
        "unused_dependency_checker_error_toolchain",
        "minimal_direct_source_deps",
    ]
]

java_import(
    name = "bazel_test_runner_deploy",
    jars = ["@bazel_tools//tools/jdk:TestRunner_deploy.jar"],
    visibility = ["//visibility:public"],
)

java_library(
    name = "PlaceHolderClassToCreateEmptyJarForScalaImport",
    srcs = ["PlaceHolderClassToCreateEmptyJarForScalaImport.java"],
    visibility = ["//visibility:public"],
)

bzl_libraries(srcs = glob([
    "*.bzl",
    "advanced_usage/*.bzl",
]))
