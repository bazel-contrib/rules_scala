load("@rules_java//java:defs.bzl", "java_library", "java_test")
load("@rules_shell//shell:sh_test.bzl", "sh_test")
load("//scala:scala.bzl", "scala_library", "scala_test")
load("//test/coverage_test:coverage_test.bzl", "coverage_test")

coverage_test(
    name = "coverage_matches_expected_test",
    # Pinned to 2.12.21: each Scala version formats coverage.dat differently, so a
    # diff against a fixed expectation needs a fixed version.
    bazel_args = ["--repo_env=SCALA_VERSION=2.12.21"],
    expected_file = "test/coverage_scalatest/expected-coverage.dat",
    target = ":test-scalatest",
)

coverage_test(
    name = "java_test_coverage_matches_expected_test",
    # Pinned for the same reason as coverage_matches_expected_test above.
    bazel_args = ["--repo_env=SCALA_VERSION=2.12.21"],
    expected_file = "test/coverage_scalatest/expected-coverage-java-test.dat",
    target = ":test-b2",
)

sh_test(
    name = "jacoco_metadata_in_runfiles_test",
    size = "large",
    srcs = ["//test/coverage_test:jacoco_metadata_runfiles_test.sh"],
    args = [
        "--target",
        "//test/coverage_scalatest:test-scalatest",
        "--instrumented-jar",
        "test/coverage_scalatest/a1.jar",
    ],
    data = [
        "//:MODULE.bazel",
        "//test/expect_build_failure:nested_bazel.sh",
    ],
    tags = [
        "no-sandbox",
        "external",
        "no-remote-exec",
        "resources:coverage_base0_lock:1",
        "resources:nested_bazel:1",
        "requires-network",
        "no-release",
        "skip-toolchain-sweep",
    ],
    target_compatible_with = select({
        "@platforms//os:windows": ["@platforms//:incompatible"],
        "//conditions:default": [],
    }),
)

coverage_test(
    name = "coverage_includes_test_targets_test",
    bazel_args = ["--instrument_test_targets=True"],
    expected_line = "SF:test/coverage_scalatest/TestWithScalaTest.scala",
    target = ":test-scalatest",
)

scala_test(
    name = "test-scalatest",
    srcs = [
        "TestWithScalaTest.scala",
    ],
    deps = [
        ":a1",
        ":a2",
        ":b1",
        ":d1",
    ],
)

java_test(
    name = "test-b2",
    srcs = [
        "TestB2.java",
    ],
    tags = ["manual"],
    test_class = "coverage_scalatest.TestB2",
    deps = [
        ":b2",
    ],
)

scala_library(
    name = "a1",
    srcs = [
        "A1.scala",
    ],
    deps = [
        ":b1",
    ],
)

scala_library(
    name = "b1",
    srcs = [
        "B1.scala",
    ],
)

scala_library(
    name = "a2",
    srcs = [
        "A2.scala",
    ],
    deps = [
        ":b2",
    ],
)

java_library(
    name = "b2",
    srcs = [
        "B2.java",
    ],
    deps = [
        ":c2",
    ],
)

scala_library(
    name = "c2",
    srcs = [
        "C2.scala",
    ],
)

scala_library(
    name = "d1",
    srcs = [
        "D1.scala",
    ],
)
