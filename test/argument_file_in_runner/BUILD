load("@rules_shell//shell:sh_test.bzl", "sh_test")

sh_test(
    name = "argument_file_in_runner_test",
    size = "large",
    srcs = ["argument_file_in_runner_test.sh"],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
        "resources:nested_base0_lock:1",
        "resources:nested_bazel:1",
    ],
    # rules_scala doesn't support argfiles on Windows yet.
    target_compatible_with = select({
        "@platforms//os:windows": ["@platforms//:incompatible"],
        "//conditions:default": [],
    }),
)
