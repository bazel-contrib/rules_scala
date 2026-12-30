"""A repository with two files that list source files with their content hash.

- `fingerprint.txt`: every file rules_scala exposes to a downstream consumer's
  `local_path_override` (see downstream_repository.bzl).
- `checkout.txt`: the same files, and the internal files that a nested `bazel`
  in this checkout can read. The `//test/expect_build_failure:checkout` target
  makes it an input of a test.

`repository_ctx.watch_tree`'s `exclude` param (which would let this watch the
whole checkout root minus a short internal-only list) needs Bazel 8+; this
checkout pins 7.7.1 (.bazelversion). TODO(#1945): remove once Bazel is
updated to 8+. So instead `_PUBLIC_DIRS` below is the
list of top-level directories a `bazel_dep(rules_scala)` consumer can
actually load from -- verified against real `load()`s in docs/*.md,
examples/*/BUILD, and rules_scala's own scala/*.bzl (e.g. `scala/toolchains.bzl`
loads `//junit:junit.bzl`, `//specs2:specs2.bzl`, `//jmh/toolchain:toolchain.bzl`,
`//scalatest:scalatest.bzl` -- toolchain plumbing, not consumer-doc-page
material, but just as load-bearing) -- not just `scala/`, `src/`,
`third_party/`. `_INTERNAL_ENTRIES` are the rest of the top level: test/CI/dev
fixtures no consumer's build reaches. `_NESTED_BUILD_*` are the internal
ones that a nested build reads. `exposed_top_level_dirs_test` fails
loudly, naming it, if a new top-level directory is in no list -- so a
missed one shows up as a failing test, not a silently stale cache.

`downstream_test` declares `fingerprint.txt` as `data`, so an edit anywhere in scope
changes it, and `joern_test`/`dicer_test` re-run; nothing in scope changes it,
and an unrelated rerun is served `(cached) PASSED`.

Unlike a `local = True` repository rule, `repository_ctx.watch_tree` ties
re-evaluation to Bazel's own file-watching (added in Bazel 7.1.0 specifically
to replace `local`'s unreliable invalidation -- see
https://github.com/bazelbuild/bazel/issues/16217) rather than "always treat as
stale", so this is skipped whenever nothing in scope changed.
"""

load("@rules_shell//shell:sh_test.bzl", "sh_test")

# Verified against real load()s -- see the module docstring.
_PUBLIC_DIRS = [
    "scala",
    "src",
    "third_party",
    "scala_proto",
    "protoc",
    "testing",
    "thrift",
    "twitter_scrooge",
    "junit",
    "specs2",
    "jmh",
    "scalatest",
    "java_stub_template",
    # The compiler source toolchains apply these patches.
    "dt_patches",
]

# Root-level files a downstream consumer's `local_path_override` also
# resolves against (MODULE.bazel decides this module's own dependency
# versions; the others are exports_files'd from the root BUILD).
_PUBLIC_ROOT_FILES = [
    "BUILD",
    "MODULE.bazel",
    "MODULE.bazel.lock",
    "scala_config.bzl",
]

# Not reachable from a consumer's build, but read by nested builds in this
# checkout.
_NESTED_BUILD_DIRS = [
    "deps",
    "test",
    "test_cross_build",
    "test_expect_failure",
    "tools",
]

_NESTED_BUILD_ROOT_FILES = [
    ".bazelignore",
    ".bazelrc",
    ".bazelversion",
    ".scalafmt.conf",
    "WORKSPACE",
    "rules_scala_test_maven.json",
]

# Test/CI/dev fixtures and repo metadata that no consumer's build and no nested
# build in this checkout reads: directories, then loose root files. `.git` and `tmp`
# aren't source. Bazel's own convenience symlinks (`bazel-bin`, `bazel-out`,
# `bazel-testlogs`, `bazel-<checkout-dir-name>` -- the last one varies by
# checkout, e.g. differs in CI) are not listed here at all;
# exposed_top_level_dirs_test.sh skips anything matching `bazel-*` by pattern
# instead of by name.
_INTERNAL_ENTRIES = [
    ".bazelci",
    ".bcr",
    ".claude",
    ".gemini",
    ".git",
    ".github",
    ".gitignore",
    ".markdownlint.json",
    "AUTHORS",
    "CODEOWNERS",
    "CONTRIBUTING.md",
    "CONTRIBUTORS",
    "Governance.md",
    "LICENSE.txt",
    "README.md",
    "dangerous_test_thirdparty_version.sh",
    "docs",
    "examples",
    "lint.sh",
    "manual_test",
    "scripts",
    "test_all.sh",
    "test_cleanup.sh",
    "test_dependency_versions.sh",
    "test_examples.sh",
    "test_intellij_aspect.sh",
    "test_lint.sh",
    "test_reproducibility.sh",
    "test_rules_scala.sh",
    "test_statsfile",
    "test_thirdparty_version",
    "test_version",
    "test_version.sh",
    "tmp",
    # Written into the checkout root by the CI runner itself, right before
    # invoking bazel -- see e.g. https://github.com/bazelbuild/continuous-integration.
    "bazelci.py",
    "collect_metrics.py",
]

# Files an OS or IDE can create anywhere under a public directory on a local
# checkout (not tracked in git, so a fresh CI clone never has these) --
# pruned from the hash below so browsing a directory in Finder or opening it
# in an IDE doesn't invalidate the fingerprint.
_LOCAL_ONLY_FILES = [".DS_Store", ".idea", ".vscode"]

# Nested builds rewrite these files, so hashing them would make the second
# `bazel test` on a checkout miss the cache. The versions come from MODULE.bazel.
_REWRITTEN_LOCK_FILES = [
    "test/compiler_sources_integrity/MODULE.bazel.lock",
    "test/proto_cross_repo_boundary/repo/MODULE.bazel.lock",
    "third_party/test/new_local_repo/MODULE.bazel.lock",
]

def _hash_files(repository_ctx, root, files, dirs):
    for name in dirs:
        repository_ctx.watch_tree(root.get_child(name))
    for name in files:
        repository_ctx.watch(root.get_child(name))

    prune = " -o ".join(
        ['-name "%s"' % name for name in _LOCAL_ONLY_FILES] +
        ['-path "%s"' % path for path in _REWRITTEN_LOCK_FILES],
    )
    result = repository_ctx.execute(
        # All paths (files and directories alike) must precede the
        # expression -- some `find` implementations (e.g. BSD find on macOS)
        # reject a path argument once the expression has started.
        #
        # `/usr/bin` goes first because Windows has its own `find` and `sort`.
        # macOS 14 and earlier have no `sha256sum`.
        # A link to a file, such as `test_cross_build/.bazelversion`, counts too.
        ["sh", "-c", 'PATH="/usr/bin:$PATH"; sha="sha256sum"; command -v $sha >/dev/null || sha="shasum -a 256"; find %s %s \\( %s \\) -prune -o \\( -type f -o -type l -exec test -f {} \\; \\) -print | LC_ALL=C sort | xargs $sha' % (
            " ".join(files),
            " ".join(dirs),
            prune,
        )],
        working_directory = str(root),
    )
    if result.return_code != 0:
        fail("Hashing rules_scala's sources failed: %s" % result.stderr)
    return result.stdout

def _impl(repository_ctx):
    root = repository_ctx.path(Label("//:MODULE.bazel")).dirname
    public = _hash_files(repository_ctx, root, _PUBLIC_ROOT_FILES, _PUBLIC_DIRS)
    nested = _hash_files(repository_ctx, root, _NESTED_BUILD_ROOT_FILES, _NESTED_BUILD_DIRS)

    repository_ctx.file("fingerprint.txt", content = public)
    repository_ctx.file("checkout.txt", content = public + nested)
    repository_ctx.file("BUILD", content = 'exports_files(["checkout.txt", "fingerprint.txt"])\n')

source_fingerprint = repository_rule(
    implementation = _impl,
    doc = "Hashes the source files that downstream consumers and nested builds read.",
)

def exposed_top_level_dirs_test(name, **kwargs):
    """Fails unless every top-level entry is in one of the lists in this file.

    Needs the real checkout, not just this test's runfiles, so it can `ls`
    the repo root -- same reason test/expect_build_failure's nested tests are
    tagged this way.
    """
    sh_test(
        name = name,
        srcs = ["exposed_top_level_dirs_test.sh"],
        args = (
            _PUBLIC_DIRS + _PUBLIC_ROOT_FILES + ["--"] +
            _NESTED_BUILD_DIRS + _NESTED_BUILD_ROOT_FILES +
            _INTERNAL_ENTRIES + _LOCAL_ONLY_FILES
        ),
        data = [
            # _nested_bazel_find_workspace resolves the real source root from
            # this symlink under `bazel test` (no BUILD_WORKSPACE_DIRECTORY).
            "//:MODULE.bazel",
            "//test/expect_build_failure:nested_bazel.sh",
        ],
        tags = ["no-sandbox", "external"],
        **kwargs
    )
