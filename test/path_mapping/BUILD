load("@rules_shell//shell:sh_test.bzl", "sh_test")
load("//scala:scala.bzl", "scala_binary")

scala_binary(
    name = "binary",
    srcs = ["Main.scala"],
    main_class = "scalarules.test.path_mapping.Main",
)

# Needs a nested `bazel aquery`: a Starlark transition, and so an analysistest,
# cannot set an `--experimental_*` flag.
sh_test(
    name = "deploy_jar_test",
    size = "large",
    srcs = ["path_mapping_test.sh"],
    args = [
        "ScalaDeployJar",
        "//test/path_mapping:binary",
    ],
    data = [
        "//:MODULE.bazel",
        "//scala/private:phases/phase_merge_jars.bzl",
        "//test/expect_build_failure:nested_bazel.sh",
    ] + glob(["*"]),
    tags = [
        "local",
        "no-release",
        "requires-network",
        "resources:nested_bazel:1",
    ],
)
