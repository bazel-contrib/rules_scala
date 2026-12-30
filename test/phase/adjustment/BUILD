load("@rules_shell//shell:sh_test.bzl", "sh_test")
load(
    "//test/phase/adjustment:phase_adjustment_test.bzl",
    "adjustment_launcher_scala_binary",
    "adjustment_launcher_singleton",
    "adjustment_replace_scala_library",
    "adjustment_replace_singleton",
    "adjustment_scala_library",
    "adjustment_singleton",
    "launcher_coverage_environment_test",
    "launcher_no_coverage_environment_test",
)

adjustment_singleton(
    name = "phase_adjustment",
    visibility = ["//visibility:public"],
)

adjustment_replace_singleton(
    name = "phase_adjustment_replace",
    visibility = ["//visibility:public"],
)

adjustment_launcher_singleton(
    name = "phase_adjustment_launcher",
    visibility = ["//visibility:public"],
)

adjustment_scala_library(
    name = "PhaseLibrary",
    srcs = ["PhaseLibrary.scala"],
)

adjustment_replace_scala_library(
    name = "PhaseLibraryReplace",
    srcs = ["PhaseLibrary.scala"],
)

adjustment_launcher_scala_binary(
    name = "PhaseBinaryLauncher",
    srcs = ["PhaseLibrary.scala"],
    main_class = "scalarules.test.phase.adjustment.PhaseLibrary",
)

launcher_coverage_environment_test(
    name = "PhaseBinaryLauncherCoverageEnvironmentTest",
    target_under_test = ":PhaseBinaryLauncher",
)

launcher_no_coverage_environment_test(
    name = "PhaseBinaryLauncherNoCoverageEnvironmentTest",
    target_under_test = ":PhaseBinaryLauncher",
)

# args go through shell tokenization, so a message with spaces needs quoting
# or it silently splits into several argv words.
[
    sh_test(
        name = target + "CustomOutputTest",
        srcs = ["//test/string_checks:string_in_file.sh"],
        args = [
            "true",
            "'%s'" % message,
            "$(rootpath %s.custom-output)" % target,
        ],
        data = ["%s.custom-output" % target],
    )
    for target, message in [
        ("PhaseLibrary", "info from phase_first phase_second redirect info from phase_first info from phase_second"),
        ("PhaseLibraryReplace", "expected info from phase_replace we should only see one info"),
        ("PhaseBinaryLauncher", "info from phase_custom_launcher"),
    ]
]
