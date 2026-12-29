"""
This test makes sure custom phases can be inserted to the desired position through phase API
"""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")
load(
    "//scala:advanced_usage/providers.bzl",
    _ScalaRulePhase = "ScalaRulePhase",
)
load(
    "//scala:advanced_usage/scala.bzl",
    _make_scala_binary = "make_scala_binary",
    _make_scala_library = "make_scala_library",
)
load(
    "//test/phase/adjustment:phase_adjustment.bzl",
    _phase_being_replaced = "phase_being_replaced",
    _phase_check_replacement = "phase_check_replacement",
    _phase_custom_launcher = "phase_custom_launcher",
    _phase_first = "phase_first",
    _phase_replace = "phase_replace",
    _phase_second = "phase_second",
    _phase_third = "phase_third",
)

# Inputs for the customizable rules
ext_adjustment = {
    "outputs": {
        "custom_output": "%{name}.custom-output",
    },
    "phase_providers": [
        "//test/phase/adjustment:phase_adjustment",
    ],
}

# The rule implementation for phase provider
def _adjustment_singleton_implementation(ctx):
    return [
        _ScalaRulePhase(
            custom_phases = [
                ("last", "", "second", _phase_second),
                ("before", "second", "first", _phase_first),
                ("after", "second", "third", _phase_third),
            ],
        ),
    ]

# The rule for phase provider
adjustment_singleton = rule(
    implementation = _adjustment_singleton_implementation,
)

adjustment_scala_library = _make_scala_library(ext_adjustment)

# Inputs for the customizable rules
ext_adjustment_replace = {
    "outputs": {
        "custom_output": "%{name}.custom-output",
    },
    "phase_providers": [
        "//test/phase/adjustment:phase_adjustment_replace",
    ],
}

# The rule implementation for phase provider
def _adjustment_replace_singleton_implementation(ctx):
    return [
        _ScalaRulePhase(
            custom_phases = [
                ("last", "", "check_replacement", _phase_check_replacement),
                ("before", "check_replacement", "being_replaced", _phase_being_replaced),
                ("replace", "being_replaced", "replace", _phase_replace),
            ],
        ),
    ]

# The rule for phase provider
adjustment_replace_singleton = rule(
    implementation = _adjustment_replace_singleton_implementation,
)

adjustment_replace_scala_library = _make_scala_library(ext_adjustment_replace)

# Inputs for the customizable rules
ext_adjustment_launcher = {
    "outputs": {
        "custom_output": "%{name}.custom-output",
    },
    "phase_providers": [
        "//test/phase/adjustment:phase_adjustment_launcher",
    ],
}

# The rule implementation for phase provider
def _adjustment_launcher_singleton_implementation(ctx):
    return [
        _ScalaRulePhase(
            custom_phases = [
                # The new name leaves the later phases without `p.write_executable`.
                ("replace", "write_executable", "custom_launcher", _phase_custom_launcher),
            ],
        ),
    ]

# The rule for phase provider
adjustment_launcher_singleton = rule(
    implementation = _adjustment_launcher_singleton_implementation,
)

adjustment_launcher_scala_binary = _make_scala_binary(ext_adjustment_launcher)

def _launcher_environment_test_impl(ctx):
    env = analysistest.begin(ctx)
    environment = analysistest.target_under_test(env)[RunEnvironmentInfo].environment
    asserts.equals(
        env,
        "env from phase_custom_launcher" if ctx.attr.coverage else None,
        environment.get("CUSTOM_LAUNCHER"),
    )
    return analysistest.end(env)

def _make_launcher_environment_test(coverage):
    return analysistest.make(
        _launcher_environment_test_impl,
        attrs = {"coverage": attr.bool(default = coverage)},
        config_settings = {"//command_line_option:collect_code_coverage": coverage},
    )

launcher_coverage_environment_test = _make_launcher_environment_test(True)

launcher_no_coverage_environment_test = _make_launcher_environment_test(False)
