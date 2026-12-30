#!/usr/bin/env bash

set -euo pipefail

exits_with_zero="$1"
passes="$2"

export TEST_PREMATURE_EXIT_FILE="${TEST_TMPDIR}/premature_exit"

if ! "${exits_with_zero}"; then
  echo "Expected ${exits_with_zero} to exit with 0." >&2
  exit 1
fi
if [[ ! -e "${TEST_PREMATURE_EXIT_FILE}" ]]; then
  echo "Expected ${exits_with_zero} to leave the premature exit file behind." >&2
  exit 1
fi

if ! "${passes}"; then
  echo "Expected ${passes} to pass." >&2
  exit 1
fi
if [[ -e "${TEST_PREMATURE_EXIT_FILE}" ]]; then
  echo "Expected ${passes} to delete the premature exit file." >&2
  exit 1
fi

for flag in -v --version; do
  if ! output="$("${passes}" "${flag}")" ||
    [[ "${output}" != "ScalaTest "*"(Built for Scala "*"All tests passed."* ]]; then
    echo "Expected ${passes} ${flag} to print the ScalaTest version and pass, got: ${output}" >&2
    exit 1
  fi
done
