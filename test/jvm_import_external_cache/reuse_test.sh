#!/usr/bin/env bash
# Checks that Bazel reuses a jvm_import_external repository across output bases
# through the repo contents cache when the jar has a checksum, and refetches it
# when it has none.
#
# Usage:
#   reuse_test.sh --expect-reuse=<true|false>

set -euo pipefail

EXPECT_REUSE=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --expect-reuse=*)
      EXPECT_REUSE="${1#*=}"
      shift
      ;;
    *)
      echo "Unexpected argument: $1" >&2
      exit 1
      ;;
  esac
done

if [[ -z "${EXPECT_REUSE}" ]]; then
  echo "Usage: reuse_test.sh --expect-reuse=<true|false>" >&2
  exit 1
fi

# shellcheck source=test/expect_build_failure/nested_bazel.sh
source "${TEST_SRCDIR:-${RUNFILES_DIR:-$0.runfiles}}/${TEST_WORKSPACE:-_main}/test/expect_build_failure/nested_bazel.sh"

# Output bases live under /tmp and this script deletes them, so every run gets
# names of its own: concurrent runs must not remove each other's bases. Keep
# the names short (Windows path length limitation).
base_a="rs_jie_a$$"
base_b="rs_jie_b$$"
work="$(mktemp -d)"

cleanup() {
  local status=$?
  # nested_bazel_setup installs its own EXIT trap, which this one replaces, so
  # keep its failure hint.
  if [[ "${status}" -ne 0 ]]; then
    _nested_bazel_home_hint
  fi
  chmod -R u+w "${work}" "/tmp/${base_a}" "/tmp/${base_b}" 2>/dev/null || true
  rm -rf "${work}" "/tmp/${base_a}" "/tmp/${base_b}"
}
# Every nested_bazel_setup call resets the EXIT trap, so install ours after each.
trap cleanup EXIT

nested_bazel_setup "${base_a}"
trap cleanup EXIT
rules_scala_dir="${NESTED_BAZEL_WORKSPACE}"

# Bazel 8.3 is the first release with both the repo contents cache and
# `repo_metadata`; older ones have nothing to check. A Bazel built without a
# release label reports "development version", which is recent enough.
release="$(nested_bazel_run info release 2>/dev/null || true)"
if [[ "${release}" =~ ^release[[:space:]]+([0-9]+)\.([0-9]+) ]]; then
  major="${BASH_REMATCH[1]}"
  minor="${BASH_REMATCH[2]}"
  if [[ "${major}" -lt 8 || ( "${major}" -eq 8 && "${minor}" -lt 3 ) ]]; then
    echo "SKIPPED: Bazel ${major}.${minor} has no repo contents cache with repo_metadata." >&2
    # CI sets this in the task that runs on a recent enough Bazel, so a
    # version mix-up there fails instead of passing without a check.
    if [[ -n "${RULES_SCALA_REQUIRE_REPO_CONTENTS_CACHE:-}" ]]; then
      exit 1
    fi
    exit 0
  fi
fi

mkdir -p "${work}/src" "${work}/ws"
cp "${NESTED_BAZEL_WORKSPACE}/.bazelversion" "${work}/ws/"
jar="${work}/src/thing.jar"
# Only the checksum is checked, so the jar need not be a valid archive.
printf 'content\n' >"${jar}"
# `shasum` ships with macOS and Git for Windows; `sha256sum` is the Linux fallback.
if command -v shasum >/dev/null; then
  sha256="$(shasum -a 256 "${jar}" | cut -d' ' -f1)"
else
  sha256="$(sha256sum "${jar}" | cut -d' ' -f1)"
fi
# Bazel needs forward-slash native paths on Windows; `cygpath -m` emits them.
jar_path="${jar}"
if command -v cygpath >/dev/null; then
  jar_path="$(cygpath -m "${jar}")"
  rules_scala_dir="$(cygpath -m "${rules_scala_dir}")"
fi
# Three slashes: a Windows path starts with the drive letter (`C:/...`), which
# `file://C:/...` would read as the host.
jar_url="file:///${jar_path#/}"
if [[ "${EXPECT_REUSE}" == "true" ]]; then
  sha_attr="artifact_sha256 = \"${sha256}\","
else
  sha_attr=""
fi

cat >"${work}/ws/MODULE.bazel" <<MODULE
module(name = "jie_cache_test")

bazel_dep(name = "rules_scala")
local_path_override(
    module_name = "rules_scala",
    path = "${rules_scala_dir}",
)

jie = use_extension("//:jie.bzl", "jie")
use_repo(jie, "thing")
MODULE
touch "${work}/ws/BUILD"
cat >"${work}/ws/jie.bzl" <<BZL
load("@rules_scala//scala:scala_maven_import_external.bzl", "java_import_external")

def _jie_impl(_):
    java_import_external(
        name = "thing",
        licenses = ["notice"],
        jar_urls = ["${jar_url}"],
        ${sha_attr}
    )

jie = module_extension(implementation = _jie_impl)
BZL

# Each output base gets a download cache of its own, so a checksummed download
# cannot come from a cache the other one filled.
fetch_args=(
  --lockfile_mode=off
  --repo_contents_cache="${work}/contents"
  --repo=@thing
)

cd "${work}/ws"
nested_bazel_run fetch "${fetch_args[@]}" --repository_cache="${work}/downloads_a" >/dev/null 2>&1 || {
  echo "The first fetch failed." >&2
  nested_bazel_run fetch "${fetch_args[@]}" --repository_cache="${work}/downloads_a" >&2
  exit 1
}

# The jar is gone, so the second output base can only get it from the repo contents cache.
rm -f "${jar}"
nested_bazel_setup "${base_b}"
trap cleanup EXIT
cd "${work}/ws"
if nested_bazel_run fetch "${fetch_args[@]}" --repository_cache="${work}/downloads_b" >"${work}/second.log" 2>&1; then
  reused=true
else
  reused=false
fi

if [[ "${reused}" != "${EXPECT_REUSE}" ]]; then
  echo "Expected the second output base to reuse the repository: ${EXPECT_REUSE}; got: ${reused}." >&2
  cat "${work}/second.log" >&2
  exit 1
fi

# Without reuse the fetch must fail because the jar's source is gone, not for
# some unrelated reason. Bazel rewrites the file URL, so match the file name.
if [[ "${EXPECT_REUSE}" == "false" ]] && ! grep -q "Error downloading .*thing\.jar" "${work}/second.log"; then
  echo "The second fetch failed, but not because the jar could not be downloaded." >&2
  cat "${work}/second.log" >&2
  exit 1
fi
