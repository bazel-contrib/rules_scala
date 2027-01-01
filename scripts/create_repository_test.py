#!/usr/bin/env python3
"""Tests for create_repository.py.

Run from the repository root with:
    python3 -m unittest discover -s scripts -p '*_test.py'
"""

import unittest
from unittest import mock

import create_repository as cr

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

    def test_keeps_pin_of_artifact_outside_the_resolved_graph(self):
        artifacts = _artifacts(srcjar_sha256='old')
        cr.ArtifactUpdater._apply_srcjar_checksums(artifacts, {})
        self.assertEqual(
            'old', artifacts['io_bazel_rules_scala_scala_library']['srcjar_sha256']
        )


class UpdateArtifactsTest(unittest.TestCase):
    LABEL = 'io_bazel_rules_scala_scala_library'

    def _resolved(self, artifact):
        return {self.LABEL: {'artifact': artifact, 'sha256': 'new', 'deps': []}}

    def test_version_change_drops_stale_srcjar_pin(self):
        artifacts = _artifacts(srcjar_sha256='old')
        cr.ArtifactUpdater._update_artifacts(
            artifacts, self._resolved('org.scala-lang:scala-library:2.13.19')
        )
        self.assertNotIn('srcjar_sha256', artifacts[self.LABEL])

    def test_unchanged_coordinates_keep_srcjar_pin(self):
        artifacts = _artifacts(srcjar_sha256='old')
        cr.ArtifactUpdater._update_artifacts(artifacts, self._resolved(COORD))
        self.assertEqual('old', artifacts[self.LABEL]['srcjar_sha256'])


class FetchSrcjarChecksumsTest(unittest.TestCase):

    def test_failed_fetch_returns_an_empty_map(self):
        resolver = cr.ArtifactResolver('unused.json')
        with mock.patch.object(
            resolver,
            '_fetch_artifacts_data',
            side_effect=cr.CreateRepositoryError('boom'),
        ):
            self.assertEqual({}, resolver._fetch_srcjar_checksums([COORD]))


class IsNewerThanTest(unittest.TestCase):

    def _is_newer(self, version, other):
        new = cr.MavenCoordinates.new
        return new(f'g:a:{version}').is_newer_than(new(f'g:a:{other}'))

    def test_release_is_newer_than_its_prereleases(self):
        for prerelease in ['1.0.0-alpha.3', '1.0.0-M4', '1.0.0-RC1']:
            self.assertTrue(self._is_newer('1.0.0', prerelease))
            self.assertFalse(self._is_newer(prerelease, '1.0.0'))

    def test_equal_versions(self):
        for version in ['1.0.0', '1.0.0-RC1']:
            self.assertFalse(self._is_newer(version, version))

    def test_numeric_components(self):
        self.assertTrue(self._is_newer('0.10.0', '0.9.9'))
        self.assertTrue(self._is_newer('33.8.0-jre', '33.5.0-jre'))


if __name__ == '__main__':
    unittest.main()
