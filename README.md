# oils-for-unix-build

macOS binaries of [oils-for-unix](https://oils.pub/), a Unix shell that can run `sh` and `bash` scripts.

## Why

We made this for [Vite Task](https://github.com/voidzero-dev/vite-task), the task runner behind `vp run` in [Vite+](https://viteplus.dev).

To cache a task, Vite Task needs to know which files it reads and writes. On macOS, it finds out by injecting a library into the task's processes with `DYLD_INSERT_LIBRARIES`. But this doesn't work for programs that come with macOS, such as `/bin/sh` and `/bin/bash`, so Vite Task can't see which files they use.

[oils-for-unix](https://oils.pub/) solves that. When a task runs `sh`, or a script that starts with `#!/bin/sh`, Vite Task runs oils-for-unix instead. The same goes for `bash`. This happens automatically, so you don't need to change your tasks.

We chose oils-for-unix because it behaves consistently with Bash and has a permissive license.

We build oils-for-unix ourselves because:

- We sometimes need fixes that oils-for-unix hasn't released yet.
- Vite Task ships with this binary, so we only want dependencies with permissive licenses. We build without GNU Readline, which is GPL.

For tools like `ls`, `cp` and `grep`, see [darwin-utils](https://github.com/wan9chi/darwin-utils).

## Usage

Vite Task already includes this binary. To use it on its own, download it from [Releases](https://github.com/wan9chi/oils-for-unix-build/releases). It runs on macOS 11 and later.

Put the shell's name first:

```sh
./oils-for-unix bash -c 'echo hi'
```

Or make a link named after the shell:

```sh
ln -s oils-for-unix bash
./bash -c 'echo hi'
```

You can use `sh`, `bash`, `osh` or `ysh`. This build is meant for running scripts, not for interactive use.

## Development

Build it on a Mac. The result is in `tmp`:

```sh
./download.sh
./build.sh arm64  # or x86_64
```

To publish a release, set the version in `version.txt`, then run the [Build and Release workflow](https://github.com/wan9chi/oils-for-unix-build/actions/workflows/release.yml). The version can be:

- An oils-for-unix release, such as `0.38.0`.
- A commit on oils-for-unix's master branch, such as `0.38.0-git-<commit>`, with the full commit hash. Use a recent commit, because oils-for-unix deletes the source archives of old ones.
