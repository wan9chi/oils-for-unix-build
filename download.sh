#!/bin/sh
set -xe

VERSION=$(cat version.txt)

rm -rf tmp
mkdir tmp

# A version like 0.38.0 builds that Oils release. A version like
# 0.38.0-git-<commit> builds the tarball that Oils CI made for that master
# commit, so fixes can ship before the next release. Use the full 40-character
# commit hash. A suffix like -r1 is for another release of the same source.
SOURCE=${VERSION%-r[0-9]*}
case "$SOURCE" in
  *-git-*)
    COMMIT=${SOURCE##*-git-}
    URL=https://op.oilshell.org/code/github-jobs/git-${COMMIT}/oils-for-unix.tar
    ;;
  *)
    URL=https://oils.pub/download/oils-for-unix-${SOURCE}.tar.gz
    ;;
esac

curl -fL -o tmp/oils-for-unix.tar "$URL"
tar -xf tmp/oils-for-unix.tar -C tmp --strip-components=1
rm tmp/oils-for-unix.tar

# Replace the parts that aren't under a permissive license. If one of these
# fails for a new version, check where its new code comes from.
for PATCH in patches/*.patch; do
  patch -d tmp -p1 --forward --fuzz=0 -i "$PWD/$PATCH"
done
