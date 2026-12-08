load("@rules_shell//shell:sh_test.bzl", "sh_test")

# Fetches a jvm_import_external repository in one output base, deletes the
# jar's source, then fetches it in a second output base that shares the first
# one's repo contents cache. The second fetch can only succeed from the cache.
sh_test(
    name = "pinned_is_reused_test",
    size = "large",
    srcs = ["reuse_test.sh"],
    args = ["--expect-reuse=true"],
    data = [
        "//:MODULE.bazel",
        "//scala:scala_maven_import_external.bzl",
        "//test/expect_build_failure:nested_bazel.sh",
    ],
    tags = [
        "resources:nested_bazel:1",
        "local",
        "no-release",
        "requires-network",
    ],
)

sh_test(
    name = "unpinned_is_not_reused_test",
    size = "large",
    srcs = ["reuse_test.sh"],
    args = ["--expect-reuse=false"],
    data = [
        "//:MODULE.bazel",
        "//scala:scala_maven_import_external.bzl",
        "//test/expect_build_failure:nested_bazel.sh",
    ],
    tags = [
        "resources:nested_bazel:1",
        "local",
        "no-release",
        "requires-network",
    ],
)
