# Copyright 2015 The Bazel Authors. All rights reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
"""Rules for supporting the Scala language."""

load("@bazel_skylib//lib:paths.bzl", "paths")
load("@rules_java//java/common:java_common.bzl", "java_common")
load("@rules_java//toolchains:toolchain_utils.bzl", "find_java_toolchain")
load(":common.bzl", "rlocationpath_from_rootpath", _collect_plugin_paths = "collect_plugin_paths")
load(":resources.bzl", _resource_paths = "paths")

def expand_location(ctx, flags):
    if hasattr(ctx.attr, "data"):
        data = ctx.attr.data
    else:
        data = []
    return [ctx.expand_location(f, data) for f in flags]

# Return the first non-empty arg. If all are empty, return the last.
def first_non_empty(*args):
    for arg in args:
        if arg:
            return arg
    return args[-1]

def compile_scala(
        ctx,
        target_label,
        output,
        manifest,
        statsfile,
        diagnosticsfile,
        scaladepsfile,
        sources,
        cjars,
        all_srcjars,
        transitive_compile_jars,
        plugins,
        resource_strip_prefix,
        resources,
        resource_jars,
        labels,
        print_compile_time,
        expect_java_output,
        scalac_jvm_flags,
        scalacopts,
        scalac,
        dependency_info,
        unused_dependency_checker_ignored_targets,
        additional_outputs,
        stamp_target_label = None,
        direct_jars = None):
    # look for any plugins:
    input_plugins = plugins
    plugins = _collect_plugin_paths(plugins)
    if dependency_info.use_analyzer:
        plugins = depset(transitive = [plugins, ctx.attr._dependency_analyzer_plugin.files])

    toolchain = ctx.toolchains["//scala:toolchain_type"]
    compiler_classpath_jars = cjars if dependency_info.dependency_mode == "direct" else transitive_compile_jars
    classpath_resources = getattr(ctx.files, "classpath_resources", [])
    scalacopts_expanded = [ctx.expand_location(v, input_plugins) for v in scalacopts]
    resource_paths = _resource_paths(resources, resource_strip_prefix)
    enable_stats_file = toolchain.enable_stats_file
    enable_diagnostics_report = toolchain.enable_diagnostics_report

    args = ctx.actions.args()
    args.set_param_file_format("multiline")
    args.use_param_file(param_file_arg = "@%s", use_always = True)
    args.add("--CurrentTarget", target_label)
    args.add("--ScalaVersion", toolchain.scala_version)
    args.add("--StampLabel", stamp_target_label if stamp_target_label != None else target_label)
    args.add("--JarOutput", output)
    args.add("--Manifest", manifest)
    args.add("--PrintCompileTime", print_compile_time)
    args.add("--ExpectJavaOutput", expect_java_output)
    args.add("--StrictDepsMode", dependency_info.strict_deps_mode)
    args.add("--CompilerDepsMode", dependency_info.compiler_deps_mode)
    args.add("--UnusedDependencyCheckerMode", dependency_info.unused_deps_mode)
    args.add("--DependencyMode", dependency_info.dependency_mode)
    args.add("--DependencyTrackingMethod", dependency_info.dependency_tracking_method)
    args.add("--StatsfileOutput", statsfile)
    args.add("--EnableDiagnosticsReport", enable_diagnostics_report)
    args.add("--EnableStatsFile", enable_stats_file)
    args.add("--DiagnosticsFile", diagnosticsfile)
    args.add("--ScalaDepsFile", scaladepsfile)
    args.add_all("--Classpath", compiler_classpath_jars)
    args.add_all("--ClasspathResourceSrcs", classpath_resources)
    args.add_all("--Files", sources)
    args.add_all("--Plugins", plugins)
    args.add_all("--ResourceTargets", [p[0] for p in resource_paths])
    args.add_all("--ResourceSources", [p[1] for p in resource_paths])
    args.add_all("--ResourceJars", resource_jars)

    output_root = output.root.path
    if scalacopts_expanded:
        args.add_all(
            "--ScalacOpts",
            [output],
            map_each = lambda jar: [opt.replace(output_root, jar.root.path) for opt in scalacopts_expanded],
            allow_closure = True,
        )
    args.add_all("--SourceJars", all_srcjars)

    if dependency_info.need_direct_info:
        if direct_jars == None:
            direct_jars = cjars
        args.add_all("--DirectJars", direct_jars)
        args.add_all("--DirectTargets", [labels[j.path] for j in direct_jars.to_list()])

    if dependency_info.need_indirect_info:
        args.add_all("--IndirectJars", transitive_compile_jars)
        args.add_all("--IndirectTargets", [labels[j.path] for j in transitive_compile_jars.to_list()])

    # ignored targets are used to calculate compiler deps too, the name of the public attribute and
    # associated fields might be misleading, but renaming is a breaking change
    if dependency_info.unused_deps_mode != "off" or dependency_info.strict_deps_mode != "off":
        args.add_all("--UnusedDepsIgnoredTargets", unused_dependency_checker_ignored_targets)

    outs = [output, statsfile, diagnosticsfile, scaladepsfile] + additional_outputs

    ins = depset(
        direct = [manifest] + sources + classpath_resources + resources + resource_jars,
        transitive = [compiler_classpath_jars, all_srcjars, plugins],
    )

    # scalac_jvm_flags passed in on the target override scalac_jvm_flags passed in on the toolchain
    # TODO: scalac worker is run with @bazel_tools//tools/jdk:runtime_toolchain_type
    # which is different from rules_java where compilation runtime is used from
    # @bazel_tools//tools/jdk:toolchain_type
    final_scalac_jvm_flags = expand_location(ctx, first_non_empty(scalac_jvm_flags, toolchain.scalac_jvm_flags))

    unmappable = [opt.replace(output_root, "") for opt in scalacopts_expanded] + final_scalac_jvm_flags
    execution_requirements = {"supports-workers": "1"}

    # Outputs such as SemanticDB files contain the paths of the sources.
    if all([source.is_source for source in sources]) and not any(["bazel-out/" in value for value in unmappable]):
        execution_requirements["supports-path-mapping"] = "1"

    ctx.actions.run(
        inputs = ins,
        outputs = outs,
        executable = scalac,
        exec_group = "scalac",
        mnemonic = "Scalac",
        progress_message = "scala %s" % target_label,
        execution_requirements = execution_requirements,
        #  when we run with a worker, the `@argfile.path` is removed and passed
        #  line by line as arguments in the protobuf. In that case,
        #  the rest of the arguments are passed to the process that
        #  starts up and stays resident.

        # In either case (worker or not), they will be jvm flags which will
        # be correctly handled since the executable is a jvm app that will
        # consume the flags on startup.
        arguments = [
            "--jvm_flag=%s" % f
            for f in final_scalac_jvm_flags
        ] + [args],

        # Path mapping gives every Scala version the same scalac path; this keeps their workers apart.
        env = {"RULES_SCALA_SCALA_VERSION": toolchain.scala_version},
    )

def compile_java(ctx, source_jars, source_files, output, extra_javac_opts, providers_of_dependencies):
    java_toolchain = specified_java_compile_toolchain(ctx)

    return java_common.compile(
        ctx,
        source_jars = source_jars,
        source_files = source_files,
        output = output,
        javac_opts = expand_location(
            ctx,
            java_common.default_javac_opts(
                java_toolchain = java_toolchain,
            ) + extra_javac_opts,
        ),
        deps = providers_of_dependencies,
        #exports can be empty since the manually created provider exposes exports
        #needs to be empty since we want the provider.compile_jars to only contain the sources ijar
        #workaround until https://github.com/bazelbuild/bazel/issues/3528 is resolved
        exports = [],
        neverlink = getattr(ctx.attr, "neverlink", False),
        java_toolchain = java_toolchain,
        strict_deps = ctx.fragments.java.strict_java_deps,
    )

def runfiles_root(ctx):
    # The java stub template exports JAVA_RUNFILES whether it discovered the
    # runfiles tree itself or inherited it from the environment, but only sets
    # TEST_SRCDIR in the former case. Matches rules_java's java_binary launcher.
    return "${JAVA_RUNFILES}/%s" % ctx.workspace_name

def specified_java_compile_toolchain(ctx):
    # Aspects such as scrooge_java_aspect are not allowed public label attrs
    # And so will still use an implicit _java_toolchain
    java_compile_toolchain = getattr(
        ctx.attr,
        "java_compile_toolchain",
        getattr(ctx.attr, "_java_toolchain", None),
    )

    return find_java_toolchain(ctx, java_compile_toolchain)

def specified_java_runtime(ctx, default_runtime = None):
    use_specified_java = "runtime_jdk" in dir(ctx.attr)
    if use_specified_java:
        return ctx.attr.runtime_jdk[java_common.JavaRuntimeInfo]
    return default_runtime

def java_bin(ctx):
    java_runtime = specified_java_runtime(
        ctx,
        default_runtime = ctx.attr._java_runtime[java_common.JavaRuntimeInfo],
    )

    java_path = str(java_runtime.java_executable_runfiles_path)

    if paths.is_absolute(java_path):
        javabin = java_path
    else:
        runfiles_root_var = runfiles_root(ctx)
        javabin = "%s/%s" % (runfiles_root_var, java_path)
    return javabin

def java_bin_rlocationpath(ctx):
    java_runtime = _java_runtime(ctx)

    if paths.is_absolute(java_runtime.java_executable_runfiles_path):
        java_bin = java_runtime.java_executable_runfiles_path
    else:
        java_bin = rlocationpath_from_rootpath(ctx, java_runtime.java_executable_runfiles_path)

    return java_bin

def java_version(ctx):
    """Returns the feature version of the Java runtime, or 0 if it is unknown."""
    return _java_runtime(ctx).version

def _java_runtime(ctx):
    return specified_java_runtime(
        ctx,
        default_runtime = ctx.attr._java_runtime[java_common.JavaRuntimeInfo],
    )

def is_windows(ctx):
    return ctx.configuration.host_path_separator == ";"
