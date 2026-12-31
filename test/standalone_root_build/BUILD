load("@rules_shell//shell:sh_test.bzl", "sh_test")

# See run_test.sh for why building these standalone is a separate check.
# `third_party/test/proto`, `test/compiler_sources_integrity`, and
# `test_cross_build` have their own such test elsewhere and are excluded.
MODULE_DIRS = [
    "test/proto_cross_repo_boundary/repo",
    "third_party/test/example_external_workspace",
    "third_party/test/new_local_repo",
]

_NESTED_BAZEL_TAGS = [
    "no-release",
    "no-remote-exec",
    "no-sandbox",
    "requires-network",
    "resources:nested_bazel:1",
    "resources:standalone_root_build_lock:1",
    "skip-toolchain-sweep",
]

[
    sh_test(
        name = module_dir.replace("/", "_") + "_standalone_root_build_test",
        size = "large",
        timeout = "eternal",
        srcs = ["run_test.sh"],
        args = [module_dir],
        data = ["//test/expect_build_failure:checkout"],
        tags = _NESTED_BAZEL_TAGS,
    )
    for module_dir in MODULE_DIRS
]
