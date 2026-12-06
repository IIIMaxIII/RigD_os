#!/usr/bin/env bash
# RIGD full client update to 1.5.3 (v1.5.3-dev.1).
set -Eeuo pipefail

VERSION="1.5.3"
TAG="v1.5.3-dev.1"
REPO="IIIMaxIII/RigD_os"
BASE_URL="${RIGD_UPDATE_BASE_URL:-https://github.com/${REPO}/releases/download/${TAG}}"
EXPECTED_INSTALL_SHA256="18c1c767bcc1b9a3f7c04d5567874a07674b806d1c426747066abaaf126c020d"
INSTALL_DIR="${RIGD_UPDATE_INSTALL_DIR:-/var/lib/rigd-update}"
CHECK_ONLY=0
TMP_DIR=""

usage() {
    cat <<EOF
RigD full client update to ${VERSION} (${TAG})

Usage:
  sudo bash full-update.sh
  bash full-update.sh --check

Options:
  --check     download and verify install.sh, do not install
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
        -h|--help) usage; exit 0 ;;
        *) die "unknown argument: $arg" ;;
    esac
done

if ((!CHECK_ONLY))             && [[ "${EUID:-$(id -u)}" -ne 0 ]]             && [[ "${RIGD_UPDATE_ALLOW_NONROOT:-0}" != "1" ]]; then
    die "run with sudo: curl -fsSL ${BASE_URL}/full-update.sh | sudo bash"
fi

for cmd in curl sha256sum; do
    command -v "$cmd" >/dev/null 2>&1 || die "$cmd is required"
done
if ((!CHECK_ONLY)); then
    command -v systemd-run >/dev/null 2>&1 || die "systemd-run is required"
fi

TMP_DIR="$(mktemp -d /var/tmp/rigd-full-update.XXXXXX)"
SUMS="$TMP_DIR/SHA256SUMS.txt"
INSTALL="$TMP_DIR/install.sh"

printf '[rigd-full-update] downloading %s/SHA256SUMS.txt\n' "$BASE_URL"
curl -fL --retry 3 --connect-timeout 15 -o "$SUMS" "$BASE_URL/SHA256SUMS.txt" \
    || die "could not download SHA256SUMS.txt"
EXPECTED="$(awk '$2 == "install.sh" {print $1; exit}' "$SUMS")"
[[ -n "$EXPECTED" ]] || die "install.sh is missing from SHA256SUMS.txt"
[[ "$EXPECTED" == "$EXPECTED_INSTALL_SHA256" ]] \
    || die "install.sh hash in SHA256SUMS.txt does not match this updater"

printf '[rigd-full-update] downloading %s/install.sh\n' "$BASE_URL"
curl -fL --retry 3 --connect-timeout 15 -o "$INSTALL" "$BASE_URL/install.sh" \
    || die "could not download install.sh"
actual="$(sha256sum "$INSTALL" | awk '{print $1}')"
[[ "$actual" == "$EXPECTED" ]] || die "install.sh SHA-256 mismatch"
printf '[rigd-full-update] SHA-256 OK\n'

if ((CHECK_ONLY)); then
    printf 'full update ready: %s (%s)\n' "$VERSION" "$TAG"
    exit 0
fi

mkdir -p "$INSTALL_DIR"
PERSISTENT="$INSTALL_DIR/install-${TAG}.sh"
cp -f "$INSTALL" "$PERSISTENT"
chmod 700 "$PERSISTENT"

printf '[rigd-full-update] starting detached full install to %s\n' "$VERSION"
systemd-run \
    --unit="rigd-full-update-$(date +%s)" \
    --collect \
    --property=Type=oneshot \
    --property=TimeoutStartSec=1800 \
    bash "$PERSISTENT" --yes \
    || die "could not start systemd-run"
printf '[rigd-full-update] update started\n'
printf '[rigd-full-update] the console session may disconnect; the rig will reconnect after the update\n'
