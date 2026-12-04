#!/bin/bash
set -euo pipefail

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# Get latest release information
URL=$(curl -s https://api.github.com/repos/gohugoio/hugo/releases/latest |
      grep browser_download_url |
      grep 'linux-amd64.tar.gz"' |
      grep extended |
      cut -d '"' -f 4 |
      head -1)

if [[ -z "$URL" ]]; then
    echo "Could not find Hugo Extended download."
    exit 1
fi

echo "Downloading: $URL"

curl -L "$URL" -o "$TMP/hugo.tar.gz"
tar -xzf "$TMP/hugo.tar.gz" -C "$TMP" hugo

sudo install "$TMP/hugo" /usr/local/bin/hugo

echo "Installed:"
hugo version
