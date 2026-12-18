#!/usr/bin/env bash
set -euo pipefail

# Keep the deployed CLI version and checksum reproducible between builds.
ARGOCD_VERSION="v3.6.7"
SHA256_HASH="ba0626c66c1edb9f2e0b19ed3bae641c9994c915abb586e3ff226a58bd19034b"
ASSET="argocd-linux-amd64"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fsSLo "${TMP_DIR}/${ASSET}" "https://github.com/argoproj/argo-cd/releases/download/${ARGOCD_VERSION}/${ASSET}"
printf '%s  %s\n' "${SHA256_HASH}" "${TMP_DIR}/${ASSET}" | sha256sum -c -
install -m 555 "${TMP_DIR}/${ASSET}" /usr/local/bin/argocd
