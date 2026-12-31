load(":patterns_test.bzl", "patterns_test")

exports_files(["Placeholder.scala"])

_FOO = "//test/dependency_tracking_patterns/foo"

_FOO_OTHER = "//test/dependency_tracking_patterns/foo:other"

_FOO_SUB = "//test/dependency_tracking_patterns/foo/sub"

_FOOBAR = "//test/dependency_tracking_patterns/foobar"

_EXTERNAL = "@example_external_workspace//export:export-lib"

_LOCAL = [
    _FOO,
    _FOO_OTHER,
    _FOO_SUB,
    _FOOBAR,
]

_ALL = _LOCAL + [_EXTERNAL]

patterns_test(
    name = "everything_test",
    included = _ALL,
    patterns = [""],
    targets = _ALL,
)

patterns_test(
    name = "nothing_test",
    patterns = [],
    targets = _ALL,
)

patterns_test(
    name = "main_repo_test",
    included = _LOCAL,
    patterns = ["@//"],
    targets = _ALL,
)

patterns_test(
    name = "package_with_slash_test",
    included = [
        _FOO,
        _FOO_OTHER,
        _FOO_SUB,
    ],
    patterns = ["@//test/dependency_tracking_patterns/foo/"],
    targets = _ALL,
)

patterns_test(
    name = "package_without_slash_test",
    included = _LOCAL,
    patterns = ["@//test/dependency_tracking_patterns/foo"],
    targets = _ALL,
)

patterns_test(
    name = "label_test",
    included = [_FOO],
    patterns = ["@//test/dependency_tracking_patterns/foo:foo"],
    targets = _ALL,
)

patterns_test(
    name = "external_repo_test",
    included = [_EXTERNAL],
    patterns = ["@example_external_workspace"],
    targets = _ALL,
)

patterns_test(
    name = "external_repo_root_test",
    included = [_EXTERNAL],
    patterns = ["@example_external_workspace//"],
    targets = _ALL,
)

patterns_test(
    name = "exclude_main_repo_test",
    included = [_EXTERNAL],
    patterns = [
        "",
        "-@//",
    ],
    targets = _ALL,
)

patterns_test(
    name = "exclude_package_test",
    included = [_FOOBAR],
    patterns = [
        "@//",
        "-@//test/dependency_tracking_patterns/foo/",
    ],
    targets = _ALL,
)

patterns_test(
    name = "exclude_label_test",
    included = [
        _FOO_OTHER,
        _FOO_SUB,
        _FOOBAR,
    ],
    patterns = [
        "@//",
        "-@//test/dependency_tracking_patterns/foo:foo",
    ],
    targets = _ALL,
)
