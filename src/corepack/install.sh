#!/bin/sh
set -e

. ./library_scripts.sh

ensure_nanolayer nanolayer_location "v1.0.0"

"$nanolayer_location" \
    install \
    devcontainer-feature \
    "ghcr.io/mamanakis/devcontainers-features/npm-package:1.1.5" \
    --option package='corepack' \
    --option version="${VERSION:-latest}" \
    --option force='true'

echo 'Done!'
