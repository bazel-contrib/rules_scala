load("@rules_java//java/common:java_common.bzl", "java_common")
load("@rules_java//java/common:java_info.bzl", "JavaInfo")

#
# PHASE: compile
#
# Compiles the Scala sources with scalac and the Java sources with javac.
# The Scala classes go into `<name>.jar`. The Java classes go into
# `<name>_java.jar`. A library rule with sources also makes an ijar when
# `build_ijar` is `True`. In a coverage build, scalac writes
# `<name>-uninstrumented.jar` for each target with sources that Bazel selects
# for instrumentation (`ctx.coverage_instrumented()`). JaCoCo then writes
# `<name>.jar` from it. The compile jar (the ijar, or the jar itself without
# `build_ijar`) comes from the uninstrumented jar, so dependents compile against
# the same classes with or without coverage.
# `scala_library_for_plugin_bootstrapping` keeps the plain jar.
# For `scala_binary`, `scala_repl`, `scala_library` and `scala_macro_library`,
# a coverage build also adds the JaCoCo runtime to `rjars`.
# The result sets `JavaInfo` in the rule's providers. `files` holds the jars of
# this target. phase_default_info uses `files`. `rjars` also holds the runtime
# jars of the dependencies. phase_runfiles, phase_merge_jars and
# phase_write_executable use `rjars`. phase_jvm_flags uses `merged_provider`.
#
load("//scala/private:common.bzl", "UninstrumentedJarsInfo")
load(
    "//scala/private:paths.bzl",
    _get_files_with_extension = "get_files_with_extension",
    _java_extension = "java_extension",
    _scala_extension = "scala_extension",
    _srcjar_extension = "srcjar_extension",
)
load(
    "//scala/private:rule_impls.bzl",
    "specified_java_compile_toolchain",
    _compile_java = "compile_java",
    _compile_scala = "compile_scala",
)
load(":resources.bzl", _resource_paths = "paths")

def phase_compile_binary(ctx, p):
    args = struct(
        buildijar = False,
        unused_dependency_checker_ignored_targets = [
            target.label
            for target in p.scalac_provider.default_classpath +
                          ctx.attr.unused_dependency_checker_ignored_targets
        ],
    )
    return _with_jacoco_runtime(ctx, _phase_compile_default(ctx, p, args))

def phase_compile_library(ctx, p):
    args = {
        "srcjars": p.collect_srcjars,
        "unused_dependency_checker_ignored_targets": [
            target.label
            for target in p.scalac_provider.default_classpath + ctx.attr.exports +
                          ctx.attr.unused_dependency_checker_ignored_targets
        ],
    }

    if hasattr(ctx.attr, "build_ijar"):
        args["buildijar"] = ctx.attr.build_ijar

    return _with_jacoco_runtime(ctx, _phase_compile_default(ctx, p, struct(**args)))

def phase_compile_library_for_plugin_bootstrapping(ctx, p):
    args = struct(
        buildijar = ctx.attr.build_ijar,
    )
    return _phase_compile_default(ctx, p, args)

def phase_compile_junit_test(ctx, p):
    args = struct(
        buildijar = False,
        implicit_junit_deps_needed_for_java_compilation = [
            ctx.attr._junit_classpath,
        ],
        unused_dependency_checker_ignored_targets = [
            target.label
            for target in p.scalac_provider.default_classpath +
                          ctx.attr.unused_dependency_checker_ignored_targets
        ] + [
            ctx.attr._junit_classpath.label,
            ctx.attr.suite_label.label,
            ctx.attr._bazel_test_runner.label,
        ],
    )
    return _phase_compile_default(ctx, p, args)

def phase_compile_repl(ctx, p):
    args = struct(
        buildijar = False,
        unused_dependency_checker_ignored_targets = [
            target.label
            for target in p.scalac_provider.default_repl_classpath +
                          ctx.attr.unused_dependency_checker_ignored_targets
        ],
    )
    return _with_jacoco_runtime(ctx, _phase_compile_default(ctx, p, args))

def phase_compile_scalatest(ctx, p):
    args = struct(
        buildijar = False,
        unused_dependency_checker_ignored_targets = [
            target.label
            for target in p.scalac_provider.default_classpath +
                          [ctx.attr._scalatest] +
                          ctx.attr.unused_dependency_checker_ignored_targets
        ],
    )
    return _phase_compile_default(ctx, p, args)

# Instrumented classes call the JaCoCo runtime when they run.
def _with_jacoco_runtime(ctx, out):
    if not ctx.configuration.coverage_enabled:
        return out
    jacocorunner = ctx.toolchains["//scala:toolchain_type"].jacocorunner
    return struct(
        files = out.files,
        rjars = depset(transitive = [out.rjars, jacocorunner.files], order = "preorder"),
        merged_provider = out.merged_provider,
        external_providers = out.external_providers,
    )

def phase_compile_common(ctx, p):
    return _phase_compile_default(ctx, p)

def _phase_compile_default(ctx, p, _args = struct()):
    toolchain = ctx.toolchains["//scala:toolchain_type"]
    buildijar_default_value = toolchain.scala_version.startswith("2.")

    return _phase_compile(
        ctx,
        p,
        _args.srcjars if hasattr(_args, "srcjars") else depset(),
        _args.buildijar if hasattr(_args, "buildijar") else buildijar_default_value,
        _args.implicit_junit_deps_needed_for_java_compilation if hasattr(_args, "implicit_junit_deps_needed_for_java_compilation") else [],
        unused_dependency_checker_ignored_targets = _args.unused_dependency_checker_ignored_targets if hasattr(_args, "unused_dependency_checker_ignored_targets") else [],
    )

def _phase_compile(
        ctx,
        p,
        srcjars,
        buildijar,
        # TODO: generalize this hack
        implicit_junit_deps_needed_for_java_compilation,
        unused_dependency_checker_ignored_targets):
    manifest = ctx.outputs.manifest
    jars = p.collect_jars.compile_jars
    rjars = p.collect_jars.transitive_runtime_jars
    transitive_compile_jars = p.collect_jars.transitive_compile_jars
    jars2labels = p.collect_jars.jars2labels.jars_to_labels
    if hasattr(p.collect_jars, "direct_jars"):
        direct_jars = p.collect_jars.direct_jars
    else:
        # A custom collect_jars phase may not return direct_jars. Macro runtime
        # jars that no direct dep owns can have no label.
        direct_jars = depset([jar for jar in jars.to_list() if jar.path in jars2labels])
    deps_providers = p.collect_jars.deps_providers
    default_classpath = p.scalac_provider.default_classpath
    toolchain = ctx.toolchains["//scala:toolchain_type"]
    plugins = toolchain.plugins + ctx.attr.plugins
    additional_outputs = []
    scalacopts = p.scalacopts

    if (hasattr(p, "semanticdb")):
        scalacopts += p.semanticdb.scalacopts
        plugins = plugins + p.semanticdb.plugin
        additional_outputs += p.semanticdb.outputs

    out = _compile_or_empty(
        ctx,
        scalacopts,
        manifest,
        jars,
        direct_jars,
        srcjars,
        buildijar,
        transitive_compile_jars,
        jars2labels,
        implicit_junit_deps_needed_for_java_compilation,
        p.dependency,
        deps_providers,
        default_classpath,
        unused_dependency_checker_ignored_targets,
        plugins,
        additional_outputs,
    )

    external_providers = {"JavaInfo": out.merged_provider}
    if ctx.configuration.coverage_enabled:
        external_providers["UninstrumentedJarsInfo"] = _uninstrumented_jars_info(ctx, p, out)

    # TODO: simplify the return values and use provider
    return struct(
        files = depset(out.full_jars),
        rjars = depset(out.full_jars, transitive = [rjars], order = "preorder"),
        merged_provider = out.merged_provider,
        external_providers = external_providers,
    )

def _uninstrumented_jars_info(ctx, p, out):
    deps = ctx.attr.deps + getattr(ctx.attr, "exports", []) + getattr(ctx.attr, "runtime_deps", [])
    jars = depset(
        [(ctx.outputs.jar, out.uninstrumented_jar)] if out.uninstrumented_jar else [],
        transitive = [dep[UninstrumentedJarsInfo].jars for dep in deps if UninstrumentedJarsInfo in dep],
    )
    macro_runtime_jars = None
    if hasattr(p, "scalainfo_provider") and p.scalainfo_provider.external_providers["ScalaInfo"].contains_macros:
        # The Scala inliner refuses to copy a method that calls the JaCoCo
        # runtime, so the macro classpath of a dependent gets the jars before
        # instrumentation. Each dependent reuses this depset.
        uninstrumented = dict(jars.to_list())
        macro_runtime_jars = depset(
            [uninstrumented.get(jar, jar) for jar in out.merged_provider.transitive_runtime_jars.to_list()],
            order = "preorder",
        )
    return UninstrumentedJarsInfo(jars = jars, macro_runtime_jars = macro_runtime_jars)

def _compile_or_empty(
        ctx,
        scalacopts,
        manifest,
        jars,
        direct_jars,
        srcjars,
        buildijar,
        transitive_compile_jars,
        jars2labels,
        implicit_junit_deps_needed_for_java_compilation,
        dependency_info,
        deps_providers,
        default_classpath,
        unused_dependency_checker_ignored_targets,
        plugins,
        additional_outputs):
    # We assume that if a srcjar is present, it is not empty
    if len(ctx.files.srcs) + len(srcjars.to_list()) == 0:
        _build_nosrc_jar(ctx)

        scala_compilation_provider = _create_scala_compilation_provider(ctx, ctx.outputs.jar, None, deps_providers)

        #  no need to build ijar when empty
        return struct(
            full_jars = [ctx.outputs.jar],
            merged_provider = scala_compilation_provider,
            uninstrumented_jar = None,
        )
    else:
        java_srcs = _get_files_with_extension(ctx, _java_extension)
        scala_srcs = _get_files_with_extension(ctx, _scala_extension)
        in_srcjars = _get_files_with_extension(ctx, _srcjar_extension)
        all_srcjars = depset(in_srcjars, transitive = [srcjars])

        sources = scala_srcs + java_srcs
        instrument = ctx.coverage_instrumented() and hasattr(ctx.attr, "_code_coverage_instrumentation_worker")
        scalac_jar = ctx.actions.declare_file(ctx.label.name + "-uninstrumented.jar") if instrument else ctx.outputs.jar
        _compile_scala(
            ctx,
            ctx.label,
            scalac_jar,
            manifest,
            ctx.outputs.statsfile,
            ctx.outputs.diagnosticsfile,
            ctx.outputs.scaladepsfile,
            sources,
            jars,
            all_srcjars,
            transitive_compile_jars,
            plugins,
            ctx.attr.resource_strip_prefix,
            ctx.files.resources,
            ctx.files.resource_jars,
            jars2labels,
            ctx.attr.print_compile_time,
            ctx.attr.expect_java_output,
            ctx.attr.scalac_jvm_flags,
            scalacopts,
            ctx.executable._scalac,
            dependency_info,
            unused_dependency_checker_ignored_targets,
            additional_outputs,
            direct_jars = direct_jars,
        )
        if instrument:
            _instrument_for_coverage(ctx, scalac_jar, ctx.outputs.jar)

        # build ijar if needed
        if buildijar:
            ijar = java_common.run_ijar(
                ctx.actions,
                jar = scalac_jar,
                target_label = ctx.label,
                java_toolchain = specified_java_compile_toolchain(ctx),
            )
        else:
            #  macro code needs to be available at compile-time,
            #  so set ijar == jar
            ijar = scalac_jar

        source_jar = _pack_source_jar(ctx, scala_srcs, in_srcjars)
        scala_compilation_provider = _create_scala_compilation_provider(ctx, ijar, source_jar, deps_providers)

        # compile the java now
        java_jar = _try_to_compile_java_jar(
            ctx,
            ijar,
            all_srcjars,
            java_srcs,
            implicit_junit_deps_needed_for_java_compilation,
            default_classpath,
        )

        full_jars = [ctx.outputs.jar]
        if java_jar:
            full_jars.insert(0, java_jar.jar)

        if java_jar:
            merged_provider = java_common.merge([java_jar.java_compilation_provider, scala_compilation_provider])
        else:
            merged_provider = scala_compilation_provider

        return struct(
            full_jars = full_jars,
            merged_provider = merged_provider,
            uninstrumented_jar = scalac_jar if instrument else None,
        )

# Instruments in place of the plain jar, so every rule that runs this target's
# classes (scala_test, java_test, or any other rule) gets instrumented classes.
def _instrument_for_coverage(ctx, input_jar, output_jar):
    args = ctx.actions.args()
    args.set_param_file_format("multiline")
    args.use_param_file("@%s", use_always = True)
    if ctx.toolchains["//scala:toolchain_type"].coverage_skip_oversized_methods:
        args.add("--skip_oversized_methods")
    args.add(input_jar)
    args.add(output_jar)
    args.add_all(ctx.files.srcs)

    ctx.actions.run(
        mnemonic = "JacocoInstrumenter",
        inputs = [input_jar],
        outputs = [output_jar],
        executable = ctx.attr._code_coverage_instrumentation_worker.files_to_run,
        execution_requirements = {"supports-workers": "1"},
        arguments = [args],
    )

def _build_nosrc_jar(ctx):
    resource_tuples = _resource_paths(ctx.files.resources, ctx.attr.resource_strip_prefix)
    # Not path-mapping safe: singlejar wants "source:target" as one token, so the path has to be
    # interpolated here rather than handed to Args as a File. Nothing opts this action in today.
    resources = [s.path + ":" + t for t, s in resource_tuples]
    skip_warn_duplicate_resources = False
    for t, _ in resource_tuples:
        if t == "reference.conf":
            # singlejar treats reference.conf as a duplicate when --warn_duplicate_resources is set
            # and drops it even if it is the only resource.
            skip_warn_duplicate_resources = True
            break

    args = ctx.actions.args()
    args.set_param_file_format("multiline")
    args.use_param_file("@%s")
    args.add("--compression")
    args.add("--normalize")
    args.add("--exclude_build_data")
    if not skip_warn_duplicate_resources:
        args.add("--warn_duplicate_resources")
    args.add("--output", ctx.outputs.jar)
    args.add_all("--resources", resources)

    ctx.actions.run(
        inputs = ctx.files.resources,
        outputs = [ctx.outputs.jar],
        executable = specified_java_compile_toolchain(ctx).single_jar,
        progress_message = "scalac %s" % ctx.label,
        arguments = [args],
    )

    ctx.actions.write(ctx.outputs.statsfile, "")
    ctx.actions.write(ctx.outputs.diagnosticsfile, "")
    ctx.actions.write(ctx.outputs.scaladepsfile, "")

def _create_scala_compilation_provider(ctx, ijar, source_jar, deps_providers):
    exports = []
    if hasattr(ctx.attr, "exports"):
        exports = [dep[JavaInfo] for dep in ctx.attr.exports]
    runtime_deps = []
    if hasattr(ctx.attr, "runtime_deps"):
        runtime_deps = [dep[JavaInfo] for dep in ctx.attr.runtime_deps]
    return JavaInfo(
        output_jar = ctx.outputs.jar,
        compile_jar = ijar,
        source_jar = source_jar,
        deps = deps_providers,
        exports = exports,
        runtime_deps = runtime_deps,
        neverlink = ctx.attr.neverlink,
    )

def _pack_source_jar(ctx, scala_srcs, input_srcjars):
    # https://github.com/bazelbuild/bazel/blob/ff6c0333e4f957bb9f7ab5401b01dbf3e9b515b1/src/main/java/com/google/devtools/build/lib/rules/java/JavaInfoBuildHelper.java#L180-L183
    # java_common.pack_sources checks for no srcs and only a single input jar
    # if so, it checks that output_source_jar is null
    # passing that, it will return the input source jar directly
    # However, pack_sources will FAIL if both output_source_jar and
    # the deprecated output_jar field are BOTH null
    # Therefore, we can return the single input jar ourselves
    if not scala_srcs and len(input_srcjars) == 1:
        return input_srcjars[0]
    else:
        output_jar = ctx.outputs.jar
        without_ext = output_jar.basename
        if output_jar.extension:
            ext_len = len("." + output_jar.extension)
            without_ext = output_jar.basename[:-ext_len]
        source_jar_name = without_ext + "-src.jar"

        output_source_jar = ctx.actions.declare_file(source_jar_name, sibling = output_jar)

        return java_common.pack_sources(
            ctx.actions,
            output_source_jar = output_source_jar,
            sources = scala_srcs,
            source_jars = input_srcjars,
            java_toolchain = specified_java_compile_toolchain(ctx),
        )

def _try_to_compile_java_jar(
        ctx,
        scala_output,
        all_srcjars,
        java_srcs,
        implicit_junit_deps_needed_for_java_compilation,
        default_classpath):
    if not java_srcs and (not (all_srcjars and ctx.attr.expect_java_output)):
        return False

    providers_of_dependencies = _collect_java_providers_of(ctx.attr.deps)
    providers_of_dependencies += _collect_java_providers_of(
        implicit_junit_deps_needed_for_java_compilation,
    )
    providers_of_dependencies += _collect_java_providers_of(
        default_classpath,
    )
    scala_sources_java_provider = _interim_java_provider_for_java_compilation(
        scala_output,
    )
    providers_of_dependencies.append(scala_sources_java_provider)

    full_java_jar = ctx.actions.declare_file(ctx.label.name + "_java.jar")

    provider = _compile_java(
        ctx,
        source_jars = all_srcjars.to_list(),
        source_files = java_srcs,
        output = full_java_jar,
        extra_javac_opts = ctx.attr.javacopts + ctx.attr.javac_jvm_flags,
        providers_of_dependencies = providers_of_dependencies,
    )

    return struct(
        ijar = provider.compile_jars.to_list().pop(),
        jar = full_java_jar,
        source_jars = provider.source_jars,
        java_compilation_provider = provider,
    )

def _collect_java_providers_of(deps):
    providers = []
    for dep in deps:
        if JavaInfo in dep:
            providers.append(dep[JavaInfo])
    return providers

def _interim_java_provider_for_java_compilation(scala_output):
    return JavaInfo(
        output_jar = scala_output,
        compile_jar = scala_output,
        neverlink = True,
    )
