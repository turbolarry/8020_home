#!/bin/sh
# Optional maintainer preflight. Normal phone installs use the RPM directly.
set -eu
cd "$(dirname "$0")/dist"
sha256sum -c SHA256SUMS
rpm -K ./callback-home-1.2.0-1.aarch64.rpm
rpm -U --test --replacepkgs ./callback-home-1.2.0-1.aarch64.rpm
sh ../pre-install
