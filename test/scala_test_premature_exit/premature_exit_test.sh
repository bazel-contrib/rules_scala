#!/usr/bin/env bash
#
# Asserts that a scala_test leaves the file named in `TEST_PREMATURE_EXIT_FILE`
# behind if a suite exits the JVM, and deletes it if all suites have ended.
#
# Usage:
#   premature_exit_test.sh <test that exits with 0> <test that passes>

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
