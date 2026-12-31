load("@rules_shell//shell:sh_test.bzl", "sh_test")

# A consumer module must be able to run `starlark_doc_extract` on its own macro
# that loads rules_scala files, with the `bzl_library` labels that its gazelle
# guesses.
sh_test(
    name = "bzl_library_consumer_test",
    size = "large",
    srcs = ["bzl_library_consumer_test.sh"],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
        "resources:nested_bazel:1",
    ],
)
