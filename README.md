# oils-for-unix-build

Builds [Oils](https://oils.pub) for macOS 11 and later, without GNU readline.

`version.txt` names the version. To release it, run the [Build and Release workflow](https://github.com/wan9chi/oils-for-unix-build/actions/workflows/release.yml). Releasing the same source again needs a new suffix, such as `-r1`, or the workflow replaces the files of the existing release.

## License

Everything in the binary has a permissive license. Oils itself is under the Apache License 2.0, and has code from Python and the Linux man-pages. Each archive has the licenses in `LICENSE.txt` and `THIRD_PARTY_NOTICES.txt`.

Two functions of Oils are derived from code under other licenses, the GPL and CC BY-SA. `patches` replaces them. For a new version of Oils, look for others like them: its sources say where code is from in comments, which the C++ that is translated from Python lacks.
