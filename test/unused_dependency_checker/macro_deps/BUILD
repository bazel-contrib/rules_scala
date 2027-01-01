load("@bazel_skylib//rules:build_test.bzl", "build_test")
load("//scala:scala.bzl", "scala_library", "scala_macro_library")
load("//test/expect_build_failure:expect_build_failure.bzl", "expect_build_failure_test")
load("//test/expect_build_failure:toolchain_transition.bzl", "toolchain_build_test")

# Regression tests for issues #2036 and #2045. The runtime jars of a macro
# library come first on the compile classpath of its dependents, also the jars
# that another direct dependency owns.
_SCALA_VERSIONS = {
    "2": "2.13.18",
    "3": "3.3.9",
}

[
    [
        scala_library(
            name = "lib_" + major,
            srcs = ["Lib.scala"],
            scala_version = version,
        ),
        scala_library(
            name = "exporter_" + major,
            scala_version = version,
            exports = [":lib_" + major],
        ),
        # Calls `lib` during the expansion, so it needs the runtime jar of `lib`.
        scala_macro_library(
            name = "macro_" + major,
            srcs = ["Macro%s.scala" % major],
            scala_version = version,
            deps = [":lib_" + major],
        ),
        scala_library(
            name = "uses_both_" + major,
            srcs = ["UsesBoth.scala"],
            scala_version = version,
            unused_dependency_checker_mode = "error",
            deps = [
                ":lib_" + major,
                ":macro_" + major,
            ],
        ),
        scala_library(
            name = "uses_both_via_exporter_" + major,
            srcs = ["UsesBoth.scala"],
            scala_version = version,
            unused_dependency_checker_mode = "error",
            deps = [
                ":exporter_" + major,
                ":macro_" + major,
            ],
        ),
        scala_library(
            name = "unused_macro_" + major,
            srcs = ["UsesLib.scala"],
            scala_version = version,
            tags = ["manual"],
            unused_dependency_checker_mode = "error",
            deps = [
                ":lib_" + major,
                ":macro_" + major,
            ],
        ),
        build_test(
            name = "used_deps_%s_test" % major,
            targets = [
                ":uses_both_" + major,
                ":uses_both_via_exporter_" + major,
            ],
        ),
        toolchain_build_test(
            name = "used_deps_ast_%s_test" % major,
            extra_toolchains = ["//test/toolchains:ast_plus_one_deps_strict_deps_error"],
            target = ":uses_both_" + major,
        ),
        toolchain_build_test(
            name = "used_deps_high_level_%s_test" % major,
            extra_toolchains = ["//test/toolchains:high_level_transitive_deps_strict_deps_error"],
            target = ":uses_both_" + major,
        ),
        expect_build_failure_test(
            name = "unused_macro_%s_test" % major,
            expect = ["unused_macro.txt"],
            reject = ["unused_lib.txt"],
            target = ":unused_macro_" + major,
        ),
    ]
    for major, version in _SCALA_VERSIONS.items()
]

scala_library(
    name = "unused_lib",
    srcs = ["UsesMacro.scala"],
    scala_version = _SCALA_VERSIONS["2"],
    tags = ["manual"],
    unused_dependency_checker_mode = "error",
    deps = [
        ":lib_2",
        ":macro_2",
    ],
)

expect_build_failure_test(
    name = "unused_lib_test",
    expect = ["unused_lib.txt"],
    target = ":unused_lib",
)

scala_library(
    name = "undeclared_lib",
    srcs = ["UsesBoth.scala"],
    scala_version = _SCALA_VERSIONS["2"],
    tags = ["manual"],
    deps = [":macro_2"],
)

expect_build_failure_test(
    name = "undeclared_lib_test",
    build_args = ["--extra_toolchains=//scala:minimal_direct_source_deps"],
    expect = ["undeclared_lib.txt"],
    target = ":undeclared_lib",
)
