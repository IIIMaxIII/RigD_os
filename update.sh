#!/usr/bin/env bash
# RIGD client update 1.5.0 -> 1.5.1 (v1.5.1-dev.1).
set -Eeuo pipefail

VERSION="1.5.1"
FROM_VERSION="1.5.0"
TAG="v1.5.1-dev.1"
REPO="IIIMaxIII/RigD_os"
ASSET="rigd-client-1.5.0-to-1.5.1-patch.zip"
URL="https://github.com/${REPO}/releases/download/${TAG}/${ASSET}"
EXPECTED_SHA256="58fd185261461f8bb3d6f994227211dd1f3eefd69e54794b9dfe9bb4b5bc409a"
CHECK_ONLY=0
FORCE=0
TMP_DIR=""

usage() {
    cat <<EOF
RigD client update ${FROM_VERSION} -> ${VERSION} (${TAG})

Usage:
  sudo bash update.sh
  sudo bash update.sh --force
  bash update.sh --check

Options:
  --check     download and verify the patch, do not install
  --force     apply even if version or file hash checks fail
  -h, --help  show this help
EOF
}

die() {
    printf 'ERROR: %s\n' "$*" >&2
    exit 1
}

cleanup() {
    if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
        rm -rf "$TMP_DIR"
    fi
}
trap cleanup EXIT

for arg in "$@"; do
    case "$arg" in
        --check) CHECK_ONLY=1 ;;
        --force) FORCE=1 ;;
        -h|--help) usage; exit 0 ;;
        *) die "unknown argument: $arg" ;;
    esac
done

if ((!CHECK_ONLY)) && [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
    die "run with sudo: curl -fsSL https://github.com/${REPO}/releases/download/${TAG}/update.sh | sudo bash"
fi

for cmd in curl sha256sum unzip; do
    command -v "$cmd" >/dev/null 2>&1 || die "$cmd is required"
done

TMP_DIR="$(mktemp -d)"
ZIP="$TMP_DIR/$ASSET"

printf '[rigd-update] downloading %s\n' "$URL"
curl -fL --retry 3 --connect-timeout 15 -o "$ZIP" "$URL" \
    || die "could not download the patch"

actual="$(sha256sum "$ZIP" | awk '{print $1}')"
[[ "$actual" == "$EXPECTED_SHA256" ]] \
    || die "SHA-256 mismatch: expected $EXPECTED_SHA256, got $actual"
printf '[rigd-update] SHA-256 OK\n'

unzip -q "$ZIP" -d "$TMP_DIR" || die "could not unpack the patch"
PATCH_DIR="$TMP_DIR/rigd-client-1.5.0-to-1.5.1-patch"
[[ -f "$PATCH_DIR/apply.sh" ]] || die "invalid patch archive"

if ((CHECK_ONLY)); then
    printf 'patch %s -> %s\n' "$FROM_VERSION" "$VERSION"
    exit 0
fi

printf '[rigd-update] applying client %s -> %s\n' "$FROM_VERSION" "$VERSION"
if ((FORCE)); then
    printf '[rigd-update] force mode enabled\n'
    bash "$PATCH_DIR/apply.sh" --force
else
    bash "$PATCH_DIR/apply.sh"
fi
printf '[rigd-update] client updated to %s\n' "$VERSION"
