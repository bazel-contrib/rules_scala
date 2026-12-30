load("@rules_shell//shell:sh_test.bzl", "sh_test")

sh_test(
    name = "action_label_test",
    size = "large",
    srcs = ["action_label_test.sh"],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
    ],
)
