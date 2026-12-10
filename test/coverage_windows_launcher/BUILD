load("//scala:scala.bzl", "scala_test")
load(
    ":windows_launcher_test.bzl",
    "coverage_launcher_test",
    "no_coverage_launcher_test",
)

# The rule writes the Windows exe launcher only on a Windows host, so the
# checks below run in the Windows CI task (test_rules_scala.sh runs test/...).
_WINDOWS_ONLY = select({
    "@platforms//os:windows": [],
    "//conditions:default": ["@platforms//:incompatible"],
})

scala_test(
    name = "test",
    srcs = ["LauncherSpec.scala"],
    tags = ["manual"],
)

coverage_launcher_test(
    name = "coverage_launcher_test",
    main_class = "io.bazel.rulesscala.scala_test.Runner",
    target_compatible_with = _WINDOWS_ONLY,
    target_under_test = ":test",
)

no_coverage_launcher_test(
    name = "no_coverage_launcher_test",
    main_class = "io.bazel.rulesscala.scala_test.Runner",
    target_compatible_with = _WINDOWS_ONLY,
    target_under_test = ":test",
)
