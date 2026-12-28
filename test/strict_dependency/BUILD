load("//scala:scala.bzl", "scala_library")
load("//test/expect_build_failure:expect_build_failure.bzl", "expect_build_failure_test", "expect_build_success_test")
load("//test/expect_build_failure:toolchain_transition.bzl", "toolchain_build_test")

# The plus_one_deps toolchain stays in test_expect_failure/: test_rules_scala.sh
# itself sets it directly for its own extra toolchain sweep, outside any
# single shell file's migration.

toolchain_build_test(
    name = "plus_one_deps_only_works_for_java_info_targets_test",
    extra_toolchains = ["//test_expect_failure/plus_one_deps:plus_one_deps"],
    target = "//test/proto:test_proto",
)

expect_build_failure_test(
    name = "internal_deps_strict_deps_error_test",
    build_args = ["--extra_toolchains=//test/toolchains:ast_plus_one_deps_strict_deps_error"],
    expect = ["expected_internal_deps_strict_deps_error.txt"],
    target = "//test/missing_direct_deps/internal_deps:transitive_dependency_user",
)

expect_build_failure_test(
    name = "internal_deps_minimal_direct_source_deps_test",
    build_args = ["--extra_toolchains=//scala:minimal_direct_source_deps"],
    expect = ["expected_internal_deps_strict_deps_error.txt"],
    target = "//test/missing_direct_deps/internal_deps:transitive_dependency_user",
)

expect_build_success_test(
    name = "internal_deps_strict_deps_warn_test",
    build_args = ["--extra_toolchains=//test/toolchains:ast_plus_one_deps_strict_deps_warn"],
    expect = ["expected_internal_deps_strict_deps_warn.txt"],
    target = "//test/missing_direct_deps/internal_deps:transitive_dependency_user",
)

# The stamped label names a bzlmod module-extension repo (not exposed via
# use_repo at the root, unlike the plain rules_scala_test_maven case below),
# so its canonical name's separator ("~" vs "+") isn't a fixed string
# across the Bazel-version matrix this suite runs under. The expected message
# starts right after that repo name, at the "//:" the label's package/target
# part starts with, so the match is unaffected by whichever separator prints.
expect_build_failure_test(
    name = "external_deps_stamped_label_test",
    build_args = ["--extra_toolchains=//test/toolchains:ast_plus_one_deps_unused_deps_error"],
    expect = ["expected_external_deps_stamped_label.txt"],
    no_fingerprint_reason = "java_lib_with_a_transitive_external_dep is a plain java_library, so it runs no rules_scala action to fingerprint",
    target = "//test/missing_direct_deps/external_deps:java_lib_with_a_transitive_external_dep",
)

scala_library(
    name = "dep_brings_scala_library",
    testonly = True,
    srcs = ["UsesScalaLibrary.scala"],
    scala_version = "2.12.21",
    tags = ["manual"],
    deps = ["@rules_scala_test_maven//:org_typelevel_cats_core_2_12"],
)

toolchain_build_test(
    name = "dep_brings_scala_library_test",
    extra_toolchains = ["//test/toolchains:high_level_transitive_deps_strict_deps_error"],
    target = ":dep_brings_scala_library",
)

scala_library(
    name = "inferred_type",
    srcs = ["InferredType.scala"],
)

scala_library(
    name = "returns_inferred_type",
    srcs = ["ReturnsInferredType.scala"],
    deps = [":inferred_type"],
)

# Fails with strict deps in the plus-one dependency mode.
scala_library(
    name = "uses_inferred_type",
    srcs = ["UsesInferredType.scala"],
    tags = ["manual"],
    deps = [":returns_inferred_type"],
)

toolchain_build_test(
    name = "uses_inferred_type_test",
    extra_toolchains = ["//test/toolchains:ast_transitive_deps_strict_deps_error"],
    target = ":uses_inferred_type",
)

expect_build_failure_test(
    name = "uses_inferred_type_plus_one_test",
    build_args = ["--extra_toolchains=//test/toolchains:ast_plus_one_deps_strict_deps_error"],
    expect = ["expected_uses_inferred_type_plus_one.txt"],
    target = ":uses_inferred_type",
)
