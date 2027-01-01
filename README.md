# oils-for-unix-build

Prebuilt macOS binaries of [Oils](https://oils.pub/), whose shell, OSH, runs `sh` and `bash` scripts.

## Why

[Vite Task](https://github.com/voidzero-dev/vite-task), the task runner behind `vp run` in [Vite+](https://viteplus.dev), caches tasks by tracking the files they read and write. On macOS, it does this by using `DYLD_INSERT_LIBRARIES` to inject a library into every program a task runs, and macOS doesn't allow that for the programs it ships, `/bin/sh` and `/bin/bash` included.

Many tasks run a shell, so Vite Task runs Oils in place of these two.

We build Oils ourselves for two reasons:

- **Unreleased changes**: Vite Task sometimes needs fixes that are in Oils's master branch, but not in a release yet.
- **Permissive licenses only**: Vite Task bundles the binary, so we leave out dependencies that aren't permissively licensed, namely GNU Readline, which is under the GPL.

Tools such as `ls`, `cp` and `grep` come from [darwin-utils](https://github.com/wan9chi/darwin-utils).

If you use Vite Task, you don't need to install this: it's built in.

## Usage

Download the archive for your architecture, `arm64` or `x86_64`, from [Releases](https://github.com/wan9chi/oils-for-unix-build/releases). It contains one binary, `oils-for-unix`, for macOS 11 or later.

Pass it the name of a shell, or run it through a link with that name:

```sh
./oils-for-unix bash -c 'echo hi'
ln -s oils-for-unix bash && ./bash -c 'echo hi'
```

The names are `sh`, `bash`, `osh`, and `ysh` for Oils's own language. Without Readline, the binaries are for running scripts rather than for interactive use.

To check that an archive was built by this repository's workflow:

```sh
gh attestation verify oils-for-unix-0.38.0-darwin-arm64.tar.gz --repo wan9chi/oils-for-unix-build
```

## Releasing

1. Set the version in `version.txt`:
   - `0.38.0` for an Oils release.
   - `0.38.0-git-<commit>` for a commit on Oils's master branch, with its full hash. Release soon after the commit, because Oils only keeps the sources of recent ones.
2. Run the [Build and Release workflow](https://github.com/wan9chi/oils-for-unix-build/actions/workflows/release.yml).

To build on your own Mac instead, into `tmp`:

```sh
./download.sh
./build.sh arm64
```
