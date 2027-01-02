#!/bin/sh

set -eu

. ./library_scripts.sh

VARIANT="${VARIANT:-oss}"

case "$VARIANT" in
    oss|bit) ;;
    *)
        echo "Unsupported Bitwarden CLI variant: '$VARIANT'. Expected 'oss' or 'bit'." >&2
        exit 1
        ;;
esac

# nanolayer is a cli utility which keeps container layers as small as possible
# source code: https://github.com/mamanakis/nanolayer
# `ensure_nanolayer` is a POSIX function that will find any existing nanolayer installations,
# and if missing - will download a temporary copy that automatically get deleted at the end
# of the script
ensure_nanolayer nanolayer_location "v1.0.0"

"$nanolayer_location" \
    install \
    devcontainer-feature \
    "ghcr.io/mamanakis/devcontainers-features/gh-release:1.0.32" \
    --option repo='bitwarden/clients' \
    --option binaryNames='bw' \
    --option releaseTagRegex='.*cli.*' \
    --option assetRegex="^bw-${VARIANT}-" \
    --option version="${VERSION:-latest}"


echo 'Done!'
