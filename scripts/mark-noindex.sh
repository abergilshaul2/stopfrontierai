#!/bin/sh
# Keeps a non-production deploy out of search engines: noindex header on every path and a
# robots.txt that disallows everything. Run on the build output just before a preview deploy.
set -eu

dist="${1:-dist}"
test -f "$dist/index.html" || { echo "mark-noindex: no build in $dist"; exit 1; }

printf '\n/*\n  X-Robots-Tag: noindex, nofollow\n' >> "$dist/_headers"
printf 'User-agent: *\nDisallow: /\n' > "$dist/robots.txt"
rm -f "$dist/sitemap.xml"
echo "mark-noindex: $dist marked noindex"
