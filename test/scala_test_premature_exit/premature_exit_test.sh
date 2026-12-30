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
