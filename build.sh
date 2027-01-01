#!/bin/sh

set -e

if [ -z "$1" ]; then
  echo "Usage: build.sh <arch>"
  echo "  arch: x86_64 or arm64"
  exit 1
fi

ARCH="$1"

export MACOSX_DEPLOYMENT_TARGET="11.0"
export CFLAGS="-arch ${ARCH}"
export CXXFLAGS="-arch ${ARCH}"
export LDFLAGS="-arch ${ARCH}"

set -x

VERSION=$(cat version.txt)
cd tmp

./configure --without-readline
_build/oils.sh

file _bin/cxx-opt-sh/oils-for-unix

# The licenses ask for copies of them next to the binary.
cp LICENSE.txt ../THIRD_PARTY_NOTICES.txt _bin/cxx-opt-sh
tar -czvf oils-for-unix-${VERSION}-darwin-${ARCH}.tar.gz -C _bin/cxx-opt-sh \
  oils-for-unix LICENSE.txt THIRD_PARTY_NOTICES.txt
