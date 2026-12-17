# annotation-cache/downloadsnpeffcache: Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased](https://github.com/annotation-cache/downloadsnpeffcache/compare/99...HEAD)

### Changed

- [#11](https://github.com/annotation-cache/downloadsnpeffcache/pull/11) - Template update for nf-core/tools version 4.0.2
- [#12](https://github.com/annotation-cache/downloadsnpeffcache/pull/12) - Switched to PRs directly to `main` (no `dev` branch)
- [#13](https://github.com/annotation-cache/downloadsnpeffcache/pull/13) - Template update for nf-core/tools version 4.2.1
- [#15](https://github.com/annotation-cache/downloadsnpeffcache/pull/15) - Declare pipeline params in a typed params block
- [#16](https://github.com/annotation-cache/downloadsnpeffcache/pull/16) - Update `nf-core-utils` to 0.8.0
- [#16](https://github.com/annotation-cache/downloadsnpeffcache/pull/16) - Read `params` only in `main.nf`
- [#17](https://github.com/annotation-cache/downloadsnpeffcache/pull/17) - Template update for nf-core/tools version 4.2.2

### Fixed

- [#12](https://github.com/annotation-cache/downloadsnpeffcache/pull/12) - Restored pipeline version `99`, reverted to `105` by the template update
- [#16](https://github.com/annotation-cache/downloadsnpeffcache/pull/16) - Fix `--help` crash
- [#16](https://github.com/annotation-cache/downloadsnpeffcache/pull/16) - Fix `--email` and `--email_on_fail` never sending
- [#16](https://github.com/annotation-cache/downloadsnpeffcache/pull/16) - Fix citations link in the startup message

### Removed

- [#13](https://github.com/annotation-cache/downloadsnpeffcache/pull/13) - Removed orphan `utils_nfcore_pipeline` tests (subworkflow not used)
- [#16](https://github.com/annotation-cache/downloadsnpeffcache/pull/16) - Remove unused MultiQC citation functions

## [99](https://github.com/annotation-cache/downloadsnpeffcache/releases/tag/99) - Cerulean Caleçon

- [#4](https://github.com/annotation-cache/downloadsnpeffcache/pull/4) - Back to dev
- [#6](https://github.com/annotation-cache/downloadsnpeffcache/pull/6) - Template update for nf-core/tools version 3.3.2
- [#7](https://github.com/annotation-cache/downloadsnpeffcache/pull/7) - Template update for nf-core/tools version 3.5.1

### `Deprecated`

- Cache 105 is deprecated for now, please use 99 instead.

## [105](https://github.com/annotation-cache/downloadsnpeffcache/releases/tag/105) - Blue Béret

- [#1](https://github.com/annotation-cache/downloadsnpeffcache/pull/1) - Initial release of annotation-cache/downloadsnpeffcache, created with the [nf-core](https://nf-co.re/) template.
- [#2](https://github.com/annotation-cache/downloadsnpeffcache/pull/2) - Build for `105` version of the cache db, with SnpEff `5.1`

### `Added`

### `Fixed`

### `Dependencies`

### `Deprecated`
