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

def _assert_records_java_version(env, argv):
    # The last argument. The launcher needs it to put a long classpath in an
    # argument file (Java 9 and later) rather than in a manifest-only jar.
    version = argv[-1] if argv else ""
    asserts.true(
        env,
        version.isdigit() and int(version) > 8,
        "ExeLauncher should get the Java version as last argument, got %s" % argv,
    )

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
    _assert_records_java_version(env, argv)
    environment = target[RunEnvironmentInfo].environment
    asserts.equals(
        env,
        ctx.attr.main_class,
        environment.get("JACOCO_MAIN_CLASS"),
        "RunEnvironmentInfo JACOCO_MAIN_CLASS",
    )

    # Before Bazel 9.3.0 the launcher wraps a long classpath in a manifest-only
    # jar. These make the runner fall back to the jars in the metadata file.
    asserts.equals(env, "1", environment.get("JACOCO_IS_JAR_WRAPPED"), "JACOCO_IS_JAR_WRAPPED")
    asserts.equals(env, ".", environment.get("JACOCO_JAVA_RUNFILES_ROOT"), "JACOCO_JAVA_RUNFILES_ROOT")
    metadata = [
        f
        for f in target[DefaultInfo].default_runfiles.files.to_list()
        if f.basename == target.label.name + ".jacoco_metadata.txt"
    ]
    asserts.equals(env, 1, len(metadata), "jacoco metadata files in the runfiles")
    if metadata:
        asserts.equals(
            env,
            metadata[0].short_path,
            environment.get("JACOCO_METADATA_JAR"),
            "JACOCO_METADATA_JAR",
        )
        writes = [
            a
            for a in analysistest.target_actions(env)
            if metadata[0] in a.outputs.to_list()
        ]
        listed = writes[0].content.split("\n") if writes else []

        # The target's own jar holds its instrumented classes.
        own_jar = "%s/%s.jar" % (target.label.package, target.label.name)
        asserts.true(
            env,
            own_jar in listed,
            "jacoco metadata should list %s, got %s" % (own_jar, listed),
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
    _assert_records_java_version(env, argv)
    asserts.false(
        env,
        "JACOCO_MAIN_CLASS" in target[RunEnvironmentInfo].environment,
        "RunEnvironmentInfo should not set JACOCO_MAIN_CLASS without coverage",
    )
    asserts.false(
        env,
        "JACOCO_METADATA_JAR" in target[RunEnvironmentInfo].environment,
        "RunEnvironmentInfo should not set JACOCO_METADATA_JAR without coverage",
    )
    return analysistest.end(env)

no_coverage_launcher_test = analysistest.make(
    _no_coverage_launcher_test_impl,
    attrs = {"main_class": attr.string(mandatory = True)},
    config_settings = {"//command_line_option:collect_code_coverage": False},
)
