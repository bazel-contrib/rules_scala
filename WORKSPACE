workspace(name = "rules_scala")

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("//scala:latest_deps.bzl", "rules_scala_dependencies")

rules_scala_dependencies()

# Before `protobuf_deps()`, which declares an older version. 6.10 is the last
# release that supports `WORKSPACE`.
rules_jvm_external_version = "6.10"

http_archive(
    name = "rules_jvm_external",
    sha256 = "2b8a43e8071bb2300565adf6f41d89a6473434633e901612ddcbbadb911bd89a",
    strip_prefix = "rules_jvm_external-%s" % rules_jvm_external_version,
    url = "https://github.com/bazelbuild/rules_jvm_external/archive/%s.zip" % rules_jvm_external_version,
)

# Only include the next two statements if using
# `--incompatible_enable_proto_toolchain_resolution`.
load("@platforms//host:extension.bzl", "host_platform_repo")

# Instantiates the `@host_platform` repo to work around:
# - https://github.com/bazelbuild/bazel/issues/22558
host_platform_repo(name = "host_platform")

# Registering @rules_scala_protoc_toolchains is optional, but still safe even
# when not using `--incompatible_enable_proto_toolchain_resolution`. Requires
# invoking the `scala_protoc_toolchains` repo rule. Register this toolchain
# before any others.
#
# Note: These toolchains will take precedence over the @protobuf toolchains when
# using `--@protobuf//bazel/toolchains:prefer_prebuilt_protoc`. Comment out this
# line when using that flag.
register_toolchains("@rules_scala_protoc_toolchains//...:all")

# Required before `rules_java_dependencies` since `rules_java` 8.16.0.
load("@bazel_features//:deps.bzl", "bazel_features_deps")

bazel_features_deps()

load("@rules_java//java:rules_java_deps.bzl", "rules_java_dependencies")

rules_java_dependencies()

load("@bazel_skylib//:workspace.bzl", "bazel_skylib_workspace")

bazel_skylib_workspace()

load("@rules_python//python:repositories.bzl", "py_repositories")

py_repositories()

load("@com_google_protobuf//:protobuf_deps.bzl", "protobuf_deps")

protobuf_deps()

load("@rules_java//java:repositories.bzl", "rules_java_toolchains")

rules_java_toolchains()

# Include this after loading `platforms` and `com_google_protobuf` to enable the
# `//protoc` prebuilt protocol compiler toolchains.
load("@rules_scala//protoc:toolchains.bzl", "scala_protoc_toolchains")

# This name can be anything, but we recommend `rules_scala_protoc_toolchains`.
scala_protoc_toolchains(name = "rules_scala_protoc_toolchains")

load("//:scala_config.bzl", "scala_config")

scala_config(
    enable_compiler_dependency_tracking = True,
    # This list must be the same as SCALA_VERSIONS in MODULE.bazel.
    scala_versions = [
        "2.12.21",
        "2.13.18",
        "3.1.3",
        "3.3.9",  # LTS
        "3.5.2",
        "3.6.4",
        "3.7.4",
        "3.8.4",
        "3.9.0",  # LTS
        "3.10.1",
    ],
)

load("//scala:toolchains.bzl", "scala_register_toolchains", "scala_toolchains")

scala_toolchains(
    fetch_sources = True,
    jmh = True,
    junit = True,
    scala_proto = True,
    scalafmt = True,
    scaladoc = True,
    scalatest = True,
    specs2 = True,
    twitter_scrooge = True,
)

register_toolchains(
    "//scala:unused_dependency_checker_error_toolchain",
    "//test/proto:scalapb_toolchain",
)

scala_register_toolchains()

# needed for the cross repo proto test
local_repository(
    name = "proto_cross_repo_boundary",
    path = "test/proto_cross_repo_boundary/repo",
)

local_repository(
    name = "test_new_local_repo",
    path = "third_party/test/new_local_repo",
)

local_repository(
    name = "example_external_workspace",
    path = "third_party/test/example_external_workspace",
)

http_archive(
    name = "bazelci_rules",
    sha256 = "eca21884e6f66a88c358e580fd67a6b148d30ab57b1680f62a96c00f9bc6a07e",
    strip_prefix = "bazelci_rules-1.0.0",
    url = "https://github.com/bazelbuild/continuous-integration/releases/download/rules-1.0.0/bazelci_rules-1.0.0.tar.gz",
)

load("@bazelci_rules//:rbe_repo.bzl", "rbe_preconfig")

buildifier_prebuilt_version = "8.5.1.4"

http_archive(
    name = "buildifier_prebuilt",
    sha256 = "a174546f7f71230f6a81fa71fc11ec1adc2a5fef49e8d847eb909b158242fa5f",
    strip_prefix = "buildifier-prebuilt-{}".format(buildifier_prebuilt_version),
    urls = ["http://github.com/keith/buildifier-prebuilt/archive/{}.tar.gz".format(buildifier_prebuilt_version)],
)

load("@buildifier_prebuilt//:deps.bzl", "buildifier_prebuilt_deps")

buildifier_prebuilt_deps()

load("@buildifier_prebuilt//:defs.bzl", "buildifier_prebuilt_register_toolchains")

buildifier_prebuilt_register_toolchains()

rbe_preconfig(
    name = "rbe_default",
    toolchain = "ubuntu2004-bazel-java11",
)

register_toolchains("//test/toolchains:java21_toolchain_definition")

load(
    "@rules_shell//shell:repositories.bzl",
    "rules_shell_dependencies",
    "rules_shell_toolchains",
)

rules_shell_dependencies()

rules_shell_toolchains()

load("@rules_jvm_external//:repositories.bzl", "rules_jvm_external_deps")

rules_jvm_external_deps()

load("@rules_jvm_external//:setup.bzl", "rules_jvm_external_setup")

rules_jvm_external_setup()

load("@rules_jvm_external//:defs.bzl", "maven_install")
load("@rules_jvm_external//:specs.bzl", "maven")

maven_install(
    name = "rules_scala_test_maven",
    artifacts = [
        # The plain "jffi" artifact doesn't ship native methods; //test/src/main/scala/scalarules/test/scala_import:jffi_native_external
        # needs the "native" classifier jar specifically to test importing a
        # classified artifact.
        maven.artifact(
            testonly = True,
            artifact = "jffi",
            classifier = "native",
            force_version = True,
            group = "com.github.jnr",
            version = "1.2.17",
        ),
        "com.google.guava:guava:21.0",
        "org.apache.commons:commons-lang3:3.18.0",
        "org.springframework:spring-core:6.2.11",
        "org.springframework:spring-tx:6.2.11",
        "org.typelevel:cats-core_2.12:2.13.0",
        "org.typelevel:kind-projector_2.12.20:0.13.4",
    ],
    fetch_sources = True,
    maven_install_json = "//:rules_scala_test_maven.json",
    repositories = [
        "https://repo.maven.apache.org/maven2",
        "https://maven-central.storage-download.googleapis.com/maven2",
        "https://mirror.bazel.build/repo1.maven.org/maven2",
    ],
)

load("@rules_scala_test_maven//:defs.bzl", "pinned_maven_install")

pinned_maven_install()

load("//test/community_build:source_fingerprint.bzl", "source_fingerprint")

source_fingerprint(name = "rules_scala_source_fingerprint")
