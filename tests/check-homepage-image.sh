#!/bin/sh
set -eu

site=${1:?Usage: sh tests/check-homepage-image.sh SITE_DIRECTORY}
image_hash=$(sha256sum "$site/img/path.webp" | cut -d ' ' -f 1)

if ! grep -Fq "img/path.webp?v=$image_hash" "$site/index.html"; then
  echo "Homepage background image URL does not match the deployed image" >&2
  exit 1
fi
