"""Analysis test for the data files in the runfiles of a target."""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

def _runfiles_hold_test(ctx):
    env = analysistest.begin(ctx)
    runfiles = analysistest.target_under_test(env)[DefaultInfo].default_runfiles.files.to_list()
    asserts.true(
        env,
        ctx.file.file in runfiles,
        "expected %s in the runfiles" % ctx.file.file.short_path,
    )
    return analysistest.end(env)

runfiles_hold_test = analysistest.make(
    _runfiles_hold_test,
    attrs = {"file": attr.label(allow_single_file = True, mandatory = True)},
)
