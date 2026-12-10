"""Analysis tests for the Windows exe launcher of `scala_test` under coverage.

`is_windows` reads the host path separator, so these tests only exercise the
Windows launcher on a Windows host. They are marked incompatible elsewhere.
"""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

_JACOCO_RUNNER = "com.google.testing.coverage.JacocoCoverageRunner"

def _exe_launcher_argv(env):
    actions = [
        a
        for a in analysistest.target_actions(env)
        if a.mnemonic == "ExeLauncher"
    ]
    asserts.equals(env, 1, len(actions), "number of ExeLauncher actions")
    return actions[0].argv if actions else []

def _coverage_launcher_test_impl(ctx):
    env = analysistest.begin(ctx)
    target = analysistest.target_under_test(env)

    argv = _exe_launcher_argv(env)
    asserts.true(
        env,
        _JACOCO_RUNNER in argv,
        "ExeLauncher should start %s, got %s" % (_JACOCO_RUNNER, argv),
    )
    asserts.false(
        env,
        ctx.attr.main_class in argv,
        "ExeLauncher should not start %s directly, got %s" % (ctx.attr.main_class, argv),
    )
    asserts.equals(
        env,
        ctx.attr.main_class,
        target[RunEnvironmentInfo].environment.get("JACOCO_MAIN_CLASS"),
        "RunEnvironmentInfo JACOCO_MAIN_CLASS",
    )
    return analysistest.end(env)

coverage_launcher_test = analysistest.make(
    _coverage_launcher_test_impl,
    attrs = {"main_class": attr.string(mandatory = True)},
    config_settings = {"//command_line_option:collect_code_coverage": True},
)

def _no_coverage_launcher_test_impl(ctx):
    env = analysistest.begin(ctx)
    target = analysistest.target_under_test(env)

    argv = _exe_launcher_argv(env)
    asserts.true(
        env,
        ctx.attr.main_class in argv,
        "ExeLauncher should start %s, got %s" % (ctx.attr.main_class, argv),
    )
    asserts.false(
        env,
        _JACOCO_RUNNER in argv,
        "ExeLauncher should not start %s without coverage, got %s" % (_JACOCO_RUNNER, argv),
    )
    asserts.false(
        env,
        "JACOCO_MAIN_CLASS" in target[RunEnvironmentInfo].environment,
        "RunEnvironmentInfo should not set JACOCO_MAIN_CLASS without coverage",
    )
    return analysistest.end(env)

no_coverage_launcher_test = analysistest.make(
    _no_coverage_launcher_test_impl,
    attrs = {"main_class": attr.string(mandatory = True)},
    config_settings = {"//command_line_option:collect_code_coverage": False},
)
