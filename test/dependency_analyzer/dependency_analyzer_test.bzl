"""Analysis tests for the configuration of the dependency analyzer plugin."""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

_PLUGIN = Label("//third_party/dependency_analyzer/src/main:dependency_analyzer")
_SCALAC = Label("//src/java/io/bazel/rulesscala/scalac:scalac")

def _input_roots(action, owner):
    return [
        f.root.path
        for f in action.inputs.to_list()
        if f.owner == owner and f.extension == "jar"
    ]

def _plugin_in_exec_config_test(ctx):
    """Fails if the plugin is not built in the same configuration as scalac.

    The plugin only runs inside scalac. Built for the target configuration, it
    pulls its deps (the reporter and protobuf-java) into that configuration as
    well, so they build a second time next to scalac's exec copies.
    """
    env = analysistest.begin(ctx)

    actions = [a for a in analysistest.target_actions(env) if a.mnemonic == "Scalac"]
    asserts.equals(env, 1, len(actions), "expected one Scalac action")
    if len(actions) != 1:
        return analysistest.end(env)
    action = actions[0]

    plugin_roots = _input_roots(action, _PLUGIN)
    scalac_roots = _input_roots(action, _SCALAC)
    asserts.equals(env, 1, len(plugin_roots), "expected the plugin jar among the Scalac inputs")
    asserts.equals(env, 1, len(scalac_roots), "expected the scalac jar among the Scalac inputs")
    if len(plugin_roots) != 1 or len(scalac_roots) != 1:
        return analysistest.end(env)

    asserts.false(
        env,
        plugin_roots[0] in [f.root.path for f in action.outputs.to_list()],
        "the plugin is built in the target configuration: %s" % plugin_roots[0],
    )

    # scalac is built for the target's Scala version, so a shared root also
    # means the plugin is.
    asserts.equals(
        env,
        scalac_roots[0],
        plugin_roots[0],
        "the plugin is not built in scalac's configuration",
    )

    return analysistest.end(env)

plugin_in_exec_config_test = analysistest.make(
    _plugin_in_exec_config_test,
    config_settings = {
        # The plugin is only passed to scalac when strict or unused deps
        # checking is on.
        "//command_line_option:extra_toolchains": [
            str(Label("//test/toolchains:high_level_transitive_deps_strict_deps_error")),
        ],
    },
)
