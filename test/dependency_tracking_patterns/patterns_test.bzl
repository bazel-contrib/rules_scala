"""Tests which targets a `scala_toolchain` dependency tracking pattern selects."""

load("@bazel_skylib//lib:unittest.bzl", "asserts", "unittest")
load("//scala:scala_toolchain.bzl", "scala_toolchain")
load("//test/expect_build_failure:toolchain_transition.bzl", "toolchains_transition")

_ModesInfo = provider("Modes of the Scalac action.", fields = ["strict", "unused"])

def _modes_aspect_impl(target, _ctx):
    for action in target.actions:
        if action.mnemonic == "Scalac":
            argv = action.argv
            return [_ModesInfo(
                strict = argv[argv.index("--StrictDepsMode") + 1],
                unused = argv[argv.index("--UnusedDependencyCheckerMode") + 1],
            )]
    fail("%s has no Scalac action" % target.label)

_modes_aspect = aspect(implementation = _modes_aspect_impl)

def _patterns_test_impl(ctx):
    env = unittest.begin(ctx)
    for targets, mode in [(ctx.attr.included, "error"), (ctx.attr.excluded, "off")]:
        for target in targets:
            asserts.equals(env, mode, target[_ModesInfo].strict, "strict deps mode of %s" % target.label)
            asserts.equals(env, mode, target[_ModesInfo].unused, "unused deps mode of %s" % target.label)
    return unittest.end(env)

_patterns_test = unittest.make(
    _patterns_test_impl,
    attrs = {
        "excluded": attr.label_list(aspects = [_modes_aspect], cfg = toolchains_transition),
        "extra_toolchains": attr.string_list(),
        "included": attr.label_list(aspects = [_modes_aspect], cfg = toolchains_transition),
    },
)

def patterns_test(name, patterns, targets, included = []):
    """Asserts that `patterns` select exactly the `included` ones of `targets`.

    Args:
      name: name of the test
      patterns: value of both the strict deps and the unused deps patterns
      targets: all targets to check
      included: targets that dependency tracking must analyze; it must skip the rest
    """
    scala_toolchain(
        name = name + "_toolchain_impl",
        dependency_mode = "plus-one",
        dependency_tracking_method = "ast",
        dependency_tracking_strict_deps_patterns = patterns,
        dependency_tracking_unused_deps_patterns = patterns,
        strict_deps_mode = "error",
        unused_dependency_checker_mode = "error",
    )
    native.toolchain(
        name = name + "_toolchain",
        toolchain = name + "_toolchain_impl",
        toolchain_type = Label("//scala:toolchain_type"),
    )
    _patterns_test(
        name = name,
        size = "small",
        excluded = [t for t in targets if t not in included],
        extra_toolchains = [str(native.package_relative_label(name + "_toolchain"))],
        included = included,
        tags = ["skip-toolchain-sweep"],
    )
