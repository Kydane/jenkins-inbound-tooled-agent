#!/usr/bin/env bash
set -euo pipefail

DEFAULT_VERSION="v3.6.7"
VERSION="${ARGOCD_VERSION:-$DEFAULT_VERSION}"
if [[ ! "$VERSION" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  printf 'Invalid Argo CD version: %s (expected vMAJOR.MINOR.PATCH)\n' "$VERSION" >&2
  exit 1
fi

ASSET="argocd-linux-amd64"
RELEASE_URL="https://github.com/argoproj/argo-cd/releases/download/${VERSION}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

if [[ "$VERSION" == "$DEFAULT_VERSION" ]]; then
  SHA256_HASH="ba0626c66c1edb9f2e0b19ed3bae641c9994c915abb586e3ff226a58bd19034b"
else
  curl -fsSLo "${TMP_DIR}/cli_checksums.txt" "${RELEASE_URL}/cli_checksums.txt"
  SHA256_HASH="$(awk -v asset="$ASSET" '$2 == asset || $2 == "*" asset { print $1 }' "${TMP_DIR}/cli_checksums.txt")"
  if [[ ! "$SHA256_HASH" =~ ^[[:xdigit:]]{64}$ ]]; then
    printf 'Missing or invalid checksum for %s in Argo CD %s\n' "$ASSET" "$VERSION" >&2
    exit 1
  fi
fi

curl -fsSLo "${TMP_DIR}/${ASSET}" "${RELEASE_URL}/${ASSET}"
printf '%s  %s\n' "${SHA256_HASH}" "${TMP_DIR}/${ASSET}" | sha256sum -c -
install -m 555 "${TMP_DIR}/${ASSET}" /usr/local/bin/argocd
