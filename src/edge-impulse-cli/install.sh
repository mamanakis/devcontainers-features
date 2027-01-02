#!/bin/sh
set -eu

. ./library_scripts.sh

ensure_nanolayer nanolayer_location "v1.0.0"

"$nanolayer_location" \
    install \
    devcontainer-feature \
    "ghcr.io/mamanakis/devcontainers-features/npm-package:1.1.4" \
    --option package='edge-impulse-cli' \
    --option version="${VERSION:-latest}" \
    --option buildDeps='python3,make,g++'

echo 'Done!'
