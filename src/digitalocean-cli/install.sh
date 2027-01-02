#!/bin/sh
set -eu

. ./library_scripts.sh

ensure_nanolayer nanolayer_location "v1.0.0"

"$nanolayer_location" \
    install \
    devcontainer-feature \
    "ghcr.io/mamanakis/devcontainers-features/gh-release:1.0.32" \
    --option repo='digitalocean/doctl' \
    --option binaryNames='doctl' \
    --option version="${VERSION:-latest}"

echo 'Done!'
