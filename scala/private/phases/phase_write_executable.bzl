load("//scala/private:common.bzl", "rlocationpath_from_file")

#
# PHASE: write executable
#
# Writes the launcher file that phase_declare_executable declares.
# phase_default_info sets this file as the executable in `DefaultInfo`. The
# launcher starts the main class of the rule with the runtime jars
# (`p.compile.rjars`) and the JVM flags. It is a shell script from the Java
# stub template, or an exe launcher on Windows. In a coverage build, the launcher
# of the test variants starts `JacocoCoverageRunner`. The phase then also
# writes `<name>.jacoco_metadata.txt` and returns it as `runfiles`.
# phase_default_info adds that file to the runfiles in `DefaultInfo`. On
# Windows it also returns `coverage_environment`, which
# phase_runenvironmentinfo_provider exports to the test.
#
load(
    "//scala/private:macros/repl_deps.bzl",
    "repl_is_known_supported",
)
load(
    "//scala/private:rule_impls.bzl",
    "expand_location",
    "first_non_empty",
    "is_windows",
    "java_bin_rlocationpath",
    "java_version",
)

def phase_write_executable_scalatest(ctx, p):
    # jvm_flags passed in on the target override scala_test_jvm_flags passed in on the
    # toolchain
    final_jvm_flags = first_non_empty(
        ctx.attr.jvm_flags,
        ctx.toolchains["//scala:toolchain_type"].scala_test_jvm_flags,
    )

    args = struct(
        jvm_flags = [
            "-DRULES_SCALA_ARGS_FILE=%s" % rlocationpath_from_file(ctx, p.runfiles.args_file),
        ] + expand_location(ctx, final_jvm_flags),
        use_jacoco = ctx.configuration.coverage_enabled,
    )
    return _phase_write_executable_default(ctx, p, args)

def phase_write_executable_repl(ctx, p):
    toolchain = ctx.toolchains["//scala:toolchain_type"]
    if not repl_is_known_supported(toolchain.scala_version):
        fail(
            "scala_repl has no repl_extra_deps range covering Scala %s. " % toolchain.scala_version +
            "Check org.scala-lang:scala3-repl_3's published POM for this version " +
            "and add a minimum minor in repl_deps.bzl (see the versions already there for the shape). " +
            "Got here via your own scala_versions override? File an issue with rules_scala instead.",
        )
    main_class = (
        "dotty.tools.repl.Main" if toolchain.scala_version.startswith("3.") else "scala.tools.nsc.MainGenericRunner"
    )
    args = struct(
        jvm_flags = ["-Dscala.usejavacp=true"] + _jacoco_output_flags(ctx) + ctx.attr.jvm_flags,
        main_class = main_class,
    )
    return _phase_write_executable_default(ctx, p, args)

def phase_write_executable_junit_test(ctx, p):
    args = struct(
        jvm_flags = p.jvm_flags + ctx.attr.jvm_flags + ["-Dcom.google.testing.junit.runner.shouldInstallTestSecurityManager=false"],
        main_class = "com.google.testing.junit.runner.BazelTestRunner",
        use_jacoco = ctx.configuration.coverage_enabled,
    )
    return _phase_write_executable_default(ctx, p, args)

def phase_write_executable_common(ctx, p):
    args = struct(jvm_flags = _jacoco_output_flags(ctx) + ctx.attr.jvm_flags)
    return _phase_write_executable_default(ctx, p, args)

# Keeps the JaCoCo runtime from writing jacoco.exec into the working directory.
def _jacoco_output_flags(ctx):
    return ["-Djacoco-agent.output=none"] if ctx.configuration.coverage_enabled else []

def _phase_write_executable_default(ctx, p, _args = struct()):
    return _phase_write_executable(
        ctx,
        p,
        p.compile.rjars,
        _args.jvm_flags if hasattr(_args, "jvm_flags") else ctx.attr.jvm_flags,
        _args.use_jacoco if hasattr(_args, "use_jacoco") else False,
        _args.main_class if hasattr(_args, "main_class") else ctx.attr.main_class,
    )

def _phase_write_executable(
        ctx,
        p,
        rjars,
        jvm_flags,
        use_jacoco,
        main_class):
    executable = p.declare_executable.executable
    wrapper = p.java_wrapper

    if (is_windows(ctx)):
        return _write_executable_windows(ctx, executable, rjars, main_class, jvm_flags, wrapper, use_jacoco)
    else:
        return _write_executable_non_windows(ctx, executable, rjars, main_class, jvm_flags, wrapper, use_jacoco)

def _write_executable_windows(ctx, executable, rjars, main_class, jvm_flags, wrapper, use_jacoco):
    jars = rjars.to_list()
    start_class = main_class
    coverage = use_jacoco and ctx.configuration.coverage_enabled
    if coverage:
        jars = jars + ctx.toolchains["//scala:toolchain_type"].jacocorunner.files.to_list()
        start_class = "com.google.testing.coverage.JacocoCoverageRunner"

    #launcher expects classpaths to be in rootpath form (ie. relative to runfiles_dir, short_path does the trick)
    classpath = ";".join([j.short_path for j in jars])

    jvm_flags_str = ";".join(jvm_flags)
    java_for_exe = java_bin_rlocationpath(ctx)

    cpfile = ctx.actions.declare_file("%s.classpath" % ctx.label.name)
    ctx.actions.write(cpfile, classpath)

    #Handle fact that some scala rules add env as an attr and some don't.
    specifiedEnv = getattr(ctx.attr, "env", {})

    ctx.actions.run(
        outputs = [executable],
        inputs = [cpfile],
        executable = ctx.attr._exe.files_to_run.executable,
        arguments = [executable.path, ctx.workspace_name, java_for_exe, start_class, cpfile.path, jvm_flags_str, str(java_version(ctx))],
        env = specifiedEnv,
        mnemonic = "ExeLauncher",
        progress_message = "Creating exe launcher",
    )

    if not coverage:
        return []

    # From Bazel 9.3.0, the launcher passes a classpath over its limit (7000
    # characters after runfiles lookup) to Java 9 and later in an argument file,
    # because LauncherFileWriter records the Java version. Then the runner sees
    # every jar.
    #
    # Older launchers, and newer ones for Java 8 or a runtime without a version,
    # pass a jar that holds only a manifest with relative `Class-Path` entries.
    # The runner of java_tools before v23.0 then falls back to the jars listed in
    # JACOCO_METADATA_JAR, relative to JACOCO_JAVA_RUNFILES_ROOT, if
    # JACOCO_IS_JAR_WRAPPED is set (it first prints a MalformedURLException for
    # the relative entries). RunEnvironmentInfo values are not expanded at run
    # time, so both paths are relative to the test's working directory, the
    # workspace directory of the runfiles tree. The fallback therefore needs a
    # runfiles tree (`--enable_runfiles`). The runner of java_tools v23.0
    # (rules_java 10.0.0) has no such fallback, so its report is then empty.
    jacoco_metadata_file = ctx.actions.declare_file(
        "%s.jacoco_metadata.txt" % ctx.attr.name,
        sibling = executable,
    )
    ctx.actions.write(jacoco_metadata_file, "\n".join([j.short_path for j in rjars.to_list()]))

    return struct(
        # The Windows java launcher of Bazel up to 9.4.0 does not export
        # JACOCO_MAIN_CLASS (fixed after that by bazelbuild/bazel#32480), so the
        # runner would not find the main class.
        coverage_environment = {
            "JACOCO_IS_JAR_WRAPPED": "1",
            "JACOCO_JAVA_RUNFILES_ROOT": ".",
            "JACOCO_MAIN_CLASS": main_class,
            "JACOCO_METADATA_JAR": jacoco_metadata_file.short_path,
        },
        runfiles = depset([jacoco_metadata_file]),
    )

def _write_executable_non_windows(ctx, executable, rjars, main_class, jvm_flags, wrapper, use_jacoco):
    template = ctx.attr._java_stub_template.files.to_list()[0]

    jvm_flags = " ".join(
        [ctx.expand_location(f, ctx.attr.data) for f in jvm_flags],
    )

    wrapper_rlocationpath = rlocationpath_from_file(ctx, wrapper)
    javabin = """export REAL_EXTERNAL_JAVA_BIN=${JAVABIN}
if [[ -z "$JAVABIN" ]]; then
  JAVABIN=$(rlocation "%s") || exit 1
  DEFAULT_JAVABIN=$(rlocation "%s") || exit 1
  export DEFAULT_JAVABIN
fi""" % (wrapper_rlocationpath, java_bin_rlocationpath(ctx))

    scala_toolchain = ctx.toolchains["//scala:toolchain_type"]

    test_runner_classpath_mode = "argsfile" if scala_toolchain.use_argument_file_in_runner else "manifest"

    if use_jacoco and ctx.configuration.coverage_enabled:
        jacocorunner = scala_toolchain.jacocorunner
        classpath = ctx.configuration.host_path_separator.join(
            ["${RUNPATH}%s" % (j.short_path) for j in rjars.to_list() + jacocorunner.files.to_list()],
        )
        jacoco_metadata_file = ctx.actions.declare_file(
            "%s.jacoco_metadata.txt" % ctx.attr.name,
            sibling = executable,
        )
        ctx.actions.write(jacoco_metadata_file, "\n".join([
            jar.short_path.replace("../", "external/")
            for jar in rjars.to_list()
        ]))
        ctx.actions.expand_template(
            template = template,
            output = executable,
            substitutions = {
                "%classpath%": "\"%s\"" % classpath,
                "%java_wrapper%": wrapper_rlocationpath,
                "%javabin%": javabin,
                "%jarbin%": _jar_path_based_on_java_bin(ctx),
                "%jvm_flags%": jvm_flags,
                "%needs_runfiles%": "",
                "%runfiles_manifest_only%": "",
                "%workspace_prefix%": ctx.workspace_name + "/",
                "%java_start_class%": "com.google.testing.coverage.JacocoCoverageRunner",
                "%set_jacoco_metadata%": "export JACOCO_METADATA_JAR=\"$JAVA_RUNFILES/{}/{}\"".format(ctx.workspace_name, jacoco_metadata_file.short_path),
                "%set_jacoco_main_class%": """export JACOCO_MAIN_CLASS={}""".format(main_class),
                "%set_jacoco_java_runfiles_root%": """export JACOCO_JAVA_RUNFILES_ROOT=$JAVA_RUNFILES/{}/""".format(ctx.workspace_name),
                "%set_java_coverage_new_implementation%": """export JAVA_COVERAGE_NEW_IMPLEMENTATION=YES""",
                "%test_runner_classpath_mode%": test_runner_classpath_mode,
            },
            is_executable = True,
        )
        return struct(runfiles = depset([jacoco_metadata_file]))
    else:
        # RUNPATH is defined here:
        # https://github.com/bazelbuild/bazel/blob/0.4.5/src/main/java/com/google/devtools/build/lib/bazel/rules/java/java_stub_template.txt#L227
        classpath = ctx.configuration.host_path_separator.join(
            ["${RUNPATH}%s" % (j.short_path) for j in rjars.to_list()],
        )
        ctx.actions.expand_template(
            template = template,
            output = executable,
            substitutions = {
                "%classpath%": "\"%s\"" % classpath,
                "%java_start_class%": main_class,
                "%java_wrapper%": wrapper_rlocationpath,
                "%javabin%": javabin,
                "%jarbin%": _jar_path_based_on_java_bin(ctx),
                "%jvm_flags%": jvm_flags,
                "%needs_runfiles%": "",
                "%runfiles_manifest_only%": "",
                "%set_jacoco_metadata%": "",
                "%set_jacoco_main_class%": "",
                "%set_jacoco_java_runfiles_root%": "",
                "%workspace_prefix%": ctx.workspace_name + "/",
                "%set_java_coverage_new_implementation%": """export JAVA_COVERAGE_NEW_IMPLEMENTATION=NO""",
                "%test_runner_classpath_mode%": test_runner_classpath_mode,
            },
            is_executable = True,
        )
        return []

def _jar_path_based_on_java_bin(ctx):
    java_bin_path = java_bin_rlocationpath(ctx)
    jar_path = java_bin_path.rpartition("/")[0] + "/jar"
    return jar_path
