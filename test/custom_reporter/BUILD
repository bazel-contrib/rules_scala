load("@rules_shell//shell:sh_test.bzl", "sh_test")

# Bazel has no native "run bazel, then assert on its output artifacts" rule, and
# the signal here -- the custom reporter's `custom_reporter_check` marker file --
# is written to the test's undeclared outputs on disk, never to stdout, so this
# can't reuse the stdout-matching expect_build_failure.bzl macros. It runs a
# nested `bazel test` and inspects the marker directly (mirroring
# test/diagnostics_reporter, which likewise runs bazel then inspects its output).
sh_test(
    name = "custom_reporter_writes_check_file_test",
    size = "large",
    srcs = ["custom_reporter_writes_check_file_test.sh"],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
        "resources:nested_base1_lock:1",
        "resources:nested_bazel:1",
    ],
)
