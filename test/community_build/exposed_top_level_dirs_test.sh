#!/usr/bin/env bash
#
# Fails if a top-level entry (file or directory) exists on disk that
# the lists in source_fingerprint.bzl don't account for -- so a new one can't
# silently miss the fingerprint's scope. `bazel-*` (this checkout's own
# convenience symlinks into Bazel's output_base, whose exact name varies by
# checkout) is skipped by pattern.
#
# Usage: exposed_top_level_dirs_test.sh <public-entry>... -- <internal-entry>...

set -euo pipefail

srcdir="${TEST_SRCDIR:-${RUNFILES_DIR:-$0.runfiles}}"
workspace="${TEST_WORKSPACE:-_main}"
# shellcheck source=test/expect_build_failure/nested_bazel.sh
source "${srcdir}/${workspace}/test/expect_build_failure/nested_bazel.sh"

root="$(_nested_bazel_find_workspace)"

known=()
while [[ "$#" -gt 0 && "$1" != "--" ]]; do
  known+=("$1")
  shift
done
shift # drop --
known+=("$@")

actual="$(cd "${root}" && find . -mindepth 1 -maxdepth 1 -exec basename {} \; | sort)"

unknown=()
while IFS= read -r entry; do
  [[ "${entry}" == bazel-* ]] && continue
  found=0
  for k in "${known[@]}"; do
    [[ "${entry}" == "${k}" ]] && found=1 && break
  done
  [[ "${found}" -eq 0 ]] && unknown+=("${entry}")
done <<< "${actual}"

if [[ "${#unknown[@]}" -eq 0 ]]; then
  echo "OK: every top-level entry is accounted for."
  exit 0
fi

echo "New top-level entry not in any list in source_fingerprint.bzl. Add it to" >&2
echo "_PUBLIC_* if a consumer's build reads it, to _NESTED_BUILD_* if only nested" >&2
echo "builds in this checkout read it, or to _INTERNAL_ENTRIES:" >&2
printf '  %s\n' "${unknown[@]}" >&2
exit 1
