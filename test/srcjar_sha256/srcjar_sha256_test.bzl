"""Checks that every Scala toolchain artifact pins its sources jar checksum."""

load("@bazel_skylib//lib:unittest.bzl", "asserts", "unittest")
load("//scala/private:macros/scala_repositories.bzl", "scala_version_artifact_ids")
load(
    "//third_party/repositories:scala_2_12.bzl",
    artifacts_2_12 = "artifacts",
    scala_version_2_12 = "scala_version",
)
load(
    "//third_party/repositories:scala_2_13.bzl",
    artifacts_2_13 = "artifacts",
    scala_version_2_13 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_1.bzl",
    artifacts_3_1 = "artifacts",
    scala_version_3_1 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_10.bzl",
    artifacts_3_10 = "artifacts",
    scala_version_3_10 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_2.bzl",
    artifacts_3_2 = "artifacts",
    scala_version_3_2 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_3.bzl",
    artifacts_3_3 = "artifacts",
    scala_version_3_3 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_4.bzl",
    artifacts_3_4 = "artifacts",
    scala_version_3_4 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_5.bzl",
    artifacts_3_5 = "artifacts",
    scala_version_3_5 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_6.bzl",
    artifacts_3_6 = "artifacts",
    scala_version_3_6 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_7.bzl",
    artifacts_3_7 = "artifacts",
    scala_version_3_7 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_8.bzl",
    artifacts_3_8 = "artifacts",
    scala_version_3_8 = "scala_version",
)
load(
    "//third_party/repositories:scala_3_9.bzl",
    artifacts_3_9 = "artifacts",
    scala_version_3_9 = "scala_version",
)

_ARTIFACTS_BY_VERSION = {
    scala_version_2_12: artifacts_2_12,
    scala_version_2_13: artifacts_2_13,
    scala_version_3_1: artifacts_3_1,
    scala_version_3_10: artifacts_3_10,
    scala_version_3_2: artifacts_3_2,
    scala_version_3_3: artifacts_3_3,
    scala_version_3_4: artifacts_3_4,
    scala_version_3_5: artifacts_3_5,
    scala_version_3_6: artifacts_3_6,
    scala_version_3_7: artifacts_3_7,
    scala_version_3_8: artifacts_3_8,
    scala_version_3_9: artifacts_3_9,
}

def _toolchain_artifacts_have_srcjar_sha256_test(ctx):
    env = unittest.begin(ctx)

    # fetch_sources defaults to True, so an unpinned sources jar is fetched unverified.
    for scala_version, artifacts in _ARTIFACTS_BY_VERSION.items():
        for artifact_id in scala_version_artifact_ids(scala_version):
            if artifact_id not in artifacts:
                continue
            asserts.true(
                env,
                "srcjar_sha256" in artifacts[artifact_id],
                "expected srcjar_sha256 for %s in Scala %s" % (artifact_id, scala_version),
            )

    return unittest.end(env)

toolchain_artifacts_have_srcjar_sha256_test = unittest.make(
    _toolchain_artifacts_have_srcjar_sha256_test,
)

def srcjar_sha256_test_suite(name):
    unittest.suite(name, toolchain_artifacts_have_srcjar_sha256_test)
