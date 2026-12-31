load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

def _worker_key_test(ctx):
    env = analysistest.begin(ctx)

    versions = [
        action.env.get("RULES_SCALA_SCALA_VERSION")
        for action in analysistest.target_actions(env)
        if action.mnemonic == "Scalac"
    ]
    asserts.equals(env, [ctx.attr.scala_version], versions)

    return analysistest.end(env)

worker_key_test = analysistest.make(
    _worker_key_test,
    attrs = {"scala_version": attr.string(mandatory = True)},
)
