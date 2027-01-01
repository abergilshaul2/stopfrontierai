#!/bin/sh
# Checks the built site before deploy: required pages exist, language/direction are right,
# no build-internal files leak into the public assets.
set -eu

dist="${1:-dist}"
fail=0

need() {
  if [ ! -f "$dist/$1" ]; then
    echo "missing: $dist/$1"
    fail=1
  fi
}

has() {
  if ! grep -qF -- "$2" "$dist/$1"; then
    echo "$dist/$1: expected to contain: $2"
    fail=1
  fi
}

need index.html
need en/index.html
need favicon.svg

if [ -f "$dist/index.html" ]; then
  has index.html 'lang="he"'
  has index.html 'dir="rtl"'
  has index.html 'href="/en/"'
fi
if [ -f "$dist/en/index.html" ]; then
  has en/index.html 'lang="en"'
  has en/index.html 'href="/"'
fi

for leaked in .bw-manifest build-manifest.json; do
  if [ -e "$dist/$leaked" ]; then
    echo "build-internal file would be published: $dist/$leaked"
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  echo "verify-dist: FAILED"
  exit 1
fi
echo "verify-dist: ok"
