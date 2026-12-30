load("@rules_shell//shell:sh_test.bzl", "sh_test")
load("//scala:scala.bzl", "scala_test")

# Manual because Bazel 8 and newer fail it.
scala_test(
    name = "exits_with_zero",
    srcs = ["ExitsWithZeroTest.scala"],
    tags = ["manual"],
)

scala_test(
    name = "passes",
    size = "small",
    srcs = ["PassesTest.scala"],
)

# Not a nested `bazel test`, because Bazel 7 ignores the premature exit file.
sh_test(
    name = "premature_exit_test",
    size = "small",
    srcs = ["premature_exit_test.sh"],
    args = [
        "$(rootpath :exits_with_zero)",
        "$(rootpath :passes)",
    ],
    data = [
        ":exits_with_zero",
        ":passes",
    ],
)
