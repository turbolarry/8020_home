#!/bin/sh
set -eu
cd "$(dirname "$0")"
for f in callback-home pre-install post-install pre-remove session user-session check.sh; do sh -n "$f"; done
awk -f home.awk /dev/null
mkdir -p dist
rpm=callback-home-1.1.1-1.aarch64.rpm
nfpm package --packager rpm --config nfpm.yaml --target "dist/$rpm"
cd dist
if command -v sha256sum >/dev/null; then
    sha256sum "$rpm" > SHA256SUMS
else
    shasum -a 256 "$rpm" > SHA256SUMS
fi
cat SHA256SUMS
