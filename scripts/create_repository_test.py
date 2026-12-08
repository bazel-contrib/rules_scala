#!/usr/bin/env python3
"""Tests for srcjar_sha256 handling in create_repository.py.

Run from the repository root with:
    python3 -m unittest scripts.create_repository_test
"""

import unittest
from unittest import mock

from scripts import create_repository as cr

COORD = 'org.scala-lang:scala-library:2.13.18'


def _artifacts(**extra):
    return {
        'io_bazel_rules_scala_scala_library': {
            'artifact': COORD,
            'sha256': 'jar',
            **extra,
        }
    }


class ApplySrcjarChecksumsTest(unittest.TestCase):

    def test_records_known_checksum(self):
        artifacts = _artifacts()
        cr.ArtifactUpdater._apply_srcjar_checksums(artifacts, {COORD: 'abc'})
        self.assertEqual(
            'abc', artifacts['io_bazel_rules_scala_scala_library']['srcjar_sha256']
        )

    def test_removes_pin_when_no_sources_jar_is_published(self):
        artifacts = _artifacts(srcjar_sha256='old')
        cr.ArtifactUpdater._apply_srcjar_checksums(artifacts, {})
        self.assertNotIn(
            'srcjar_sha256', artifacts['io_bazel_rules_scala_scala_library']
        )

    def test_failed_fetch_keeps_existing_pins(self):
        artifacts = _artifacts(srcjar_sha256='old')
        cr.ArtifactUpdater._apply_srcjar_checksums(artifacts, None)
        self.assertEqual(
            'old', artifacts['io_bazel_rules_scala_scala_library']['srcjar_sha256']
        )


class FetchSrcjarChecksumsTest(unittest.TestCase):

    def test_failed_fetch_is_not_reported_as_an_empty_map(self):
        resolver = cr.ArtifactResolver('unused.json')
        with mock.patch.object(
            resolver,
            '_fetch_artifacts_data',
            side_effect=cr.CreateRepositoryError('boom'),
        ):
            self.assertIsNone(resolver._fetch_srcjar_checksums([COORD]))


if __name__ == '__main__':
    unittest.main()
