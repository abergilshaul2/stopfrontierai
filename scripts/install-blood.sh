#!/bin/sh
# Installs the pinned Blood toolchain (linux-x86_64) and checks its SHA-256.
# Pin lives here so CI and local setups agree; bump with `blood rewrite --to X.Y.Z`.
set -eu

BLOOD_VERSION="0.0.30"
BLOOD_SHA256="634709a5df3dcea0b6922ad6d48c426cfe92987f1457c4a13e678ab4915cf1ab"

dest="${1:-$HOME/.blood/toolchains/v$BLOOD_VERSION}"
if [ -x "$dest/blood" ] && "$dest/blood" --version | grep -q "blood $BLOOD_VERSION "; then
  echo "blood $BLOOD_VERSION already at $dest"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
archive="$tmp/blood.tar.gz"
curl --fail --silent --show-error --location --retry 3 --max-time 180 \
  "https://github.com/anomalyco/blood/releases/download/v$BLOOD_VERSION/blood-$BLOOD_VERSION-linux-x86_64.tar.gz" \
  -o "$archive"
echo "$BLOOD_SHA256  $archive" | sha256sum -c -
mkdir -p "$dest"
tar -xzf "$archive" -C "$dest"
echo "installed blood $BLOOD_VERSION to $dest"
