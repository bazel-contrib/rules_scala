load("@rules_shell//shell:sh_test.bzl", "sh_test")
load(":compiler_dependency_tracking_test.bzl", "compiler_dependency_tracking_test_suite")

compiler_dependency_tracking_test_suite(name = "compiler_dependency_tracking_test")

# The scalac Javac action must carry the scala-library matching the configured
# SCALA_VERSION. Same check, once per major version, off one parameterised script.
[
    sh_test(
        name = "scalac_javac_uses_scala_library_%s_test" % suffix,
        size = "large",
        srcs = ["scalac_javac_scala_library_test.sh"],
        args = [
            scala_version,
            expected_library,
        ],
        data = ["//test/expect_build_failure:checkout"],
        tags = [
            "resources:scala_config_lock:1",
            "resources:nested_bazel:1",
            "no-release",
            "no-remote-exec",
            "no-sandbox",
            "requires-network",
        ],
    )
    for suffix, scala_version, expected_library in [
        ("2_12", "2.12.21", "scala-library-2.12"),
        ("2_13", "2.13.18", "scala-library-2.13"),
    ]
]

# A fake SCALA_VERSION must flow through into the generated @rules_scala_config
# config.bzl.
sh_test(
    name = "config_bzl_reflects_scala_version_test",
    size = "large",
    srcs = ["config_bzl_reflects_env_test.sh"],
    args = [
        "--repo_env=SCALA_VERSION=0.0.0",
        "SCALA_MAJOR_VERSION=.0[.]0.$$",
    ],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "resources:scala_config_lock:1",
        "resources:nested_bazel:1",
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
    ],
)

# The True override proves the module extension passes the environment value
# through to the generated repository config. Parsing itself has cheap unit tests.
sh_test(
    name = "config_bzl_reflects_compiler_tracking_true_env_test",
    size = "large",
    srcs = ["config_bzl_reflects_env_test.sh"],
    args = [
        "--repo_env=ENABLE_COMPILER_DEPENDENCY_TRACKING=True",
        "ENABLE_COMPILER_DEPENDENCY_TRACKING=True",
    ],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "resources:scala_config_lock:1",
        "resources:nested_bazel:1",
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
    ],
)

sh_test(
    name = "version_check_overrides_test",
    size = "large",
    srcs = ["version_check_overrides_test.sh"],
    data = ["//test/expect_build_failure:checkout"],
    tags = [
        "no-release",
        "no-remote-exec",
        "no-sandbox",
        "requires-network",
    ],
)
