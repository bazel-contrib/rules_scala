# Shared helpers for asserting on the outcome of a `bazel build` (which Bazel
# has no native rule for): expect_build_failure.sh drives the assertion, and
# nested_bazel.sh holds the common nested-`bazel` runner it (and other build-
# outcome tests, e.g. //test/macros:expect_no_ijar.sh) source at runtime.
exports_files(
    [
        "expect_build_failure.sh",
        "nested_bazel.sh",
        "no_recompilation_test.sh",
    ],
    visibility = ["//visibility:public"],
)

# For a test that runs a nested `bazel` with nested_bazel.sh and cannot name its
# inputs. It runs again after any change to the files that the nested build can
# read. A test that edits these files must be `exclusive` and restore them.
filegroup(
    name = "checkout",
    srcs = [
        "nested_bazel.sh",
        "//:MODULE.bazel",
        "@rules_scala_source_fingerprint//:checkout.txt",
    ],
    visibility = ["//visibility:public"],
)
