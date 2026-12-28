#!/usr/bin/env bash
#
# Asserts that an action supports path mapping: under
# `--experimental_output_paths=strip`, Bazel replaces the configuration in its
# output paths, so its command line shows `bazel-out/cfg/bin`.
#
# The nested `bazel` runner (and the rationale for it) lives in the shared
# nested_bazel.sh helper this script sources.
#
# Usage:
#   path_mapping_test.sh <mnemonic> <target>

set -euo pipefail

# shellcheck source=test/expect_build_failure/nested_bazel.sh
source "${TEST_SRCDIR:-${RUNFILES_DIR:-$0.runfiles}}/${TEST_WORKSPACE:-_main}/test/expect_build_failure/nested_bazel.sh"

mnemonic="$1"
target="$2"

nested_bazel_setup "rules_scala_expect_build_failure_output_base"

if ! output="$(nested_bazel_run aquery --experimental_output_paths=strip \
  "mnemonic(\"${mnemonic}\", ${target})" 2>&1)"; then
  echo "Nested \`bazel aquery\` failed:" >&2
  echo "${output}" >&2
  exit 1
fi

# The other lines, such as `Outputs:`, always show the real paths.
command_line="$(sed -n '/^  Command Line:/,$p' <<<"${output}")"
if ! grep --quiet --fixed-strings "bazel-out/cfg/bin/" <<<"${command_line}" ||
  grep "bazel-out/" <<<"${command_line}" | grep --quiet --invert-match "bazel-out/cfg/"; then
  echo "Expected only mapped output paths in the command line of ${mnemonic}:" >&2
  echo "${output}" >&2
  exit 1
fi
