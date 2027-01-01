#!/usr/bin/env bash
#
# Asserts whether an action supports path mapping: under
# `--experimental_output_paths=strip`, Bazel then replaces the configuration in
# its output paths, so its command line shows `bazel-out/cfg/bin`.
#
# The nested `bazel` runner (and the rationale for it) lives in the shared
# nested_bazel.sh helper this script sources.
#
# Usage:
#   path_mapping_test.sh <mapped|unmapped> <mnemonic> <target> [<build flag>...]

set -euo pipefail

# shellcheck source=test/expect_build_failure/nested_bazel.sh
source "${TEST_SRCDIR:-${RUNFILES_DIR:-$0.runfiles}}/${TEST_WORKSPACE:-_main}/test/expect_build_failure/nested_bazel.sh"

expected="$1"
mnemonic="$2"
target="$3"
shift 3

nested_bazel_setup "nested_base0"

if ! output="$(nested_bazel_run aquery --experimental_output_paths=strip "$@" \
  "mnemonic(\"${mnemonic}\", ${target})" 2>&1)"; then
  echo "Nested \`bazel aquery\` failed:" >&2
  echo "${output}" >&2
  exit 1
fi

# The other lines, such as `Outputs:`, always show the real paths.
command_line="$(sed -n '/^  Command Line:/,$p' <<<"${output}")"
actual=mapped
if ! grep --quiet --fixed-strings "bazel-out/cfg/bin/" <<<"${command_line}"; then
  actual=unmapped
elif grep "bazel-out/" <<<"${command_line}" | grep --quiet --invert-match "bazel-out/cfg/"; then
  actual="partly mapped"
fi

if [[ -z "${command_line}" || "${actual}" != "${expected}" ]]; then
  echo "Expected ${expected} output paths in the command line of ${mnemonic}, but they are ${actual}:" >&2
  echo "${output}" >&2
  exit 1
fi
