#!/usr/bin/env bash
# RIGD client installer for GitHub releases.
set -Eeuo pipefail

CLIENT_VERSION="1.5.1"
RELEASE_TAG="v1.5.1-dev.1"
REPO="IIIMaxIII/RigD_os"
ASSET="rigd-client-1.5.1-full.zip"
DEFAULT_URL="https://github.com/${REPO}/releases/download/${RELEASE_TAG}/${ASSET}"
DEFAULT_SHA256="7354541372e777de5f155c70ab0108662e23ec9eb3958a7b63dec6675eaf1c0b"

PACKAGE_URL="${RIGD_CLIENT_URL:-$DEFAULT_URL}"
PACKAGE_SHA256="${RIGD_CLIENT_SHA256:-$DEFAULT_SHA256}"
CHECK_ONLY=0
ARGS=()
TMP_DIR=""

usage() {
    cat <<EOF
RigD client installer ${CLIENT_VERSION} (${RELEASE_TAG})

Usage:
  Interactive:
    curl -fsSL https://github.com/${REPO}/releases/download/${RELEASE_TAG}/install.sh \\
      | sudo bash -s --

  Non-interactive:
    curl -fsSL https://github.com/${REPO}/releases/download/${RELEASE_TAG}/install.sh \\
      | sudo bash -s -- --token '<rig-token>' --yes

Options:
  --token TOKEN       Rig token
  --yes, -y           No confirmation prompts (non-interactive)
  --lang en|ru        Installer language
  --hive-off          Disable Hive after installation
  --keep-netpre       Keep hive-netpre.service when disabling Hive
  --no-apt-update     Skip apt-get update
  --package-url URL   Use another client zip
  --sha256 HEX        Expected SHA-256 for --package-url
  --check             Download, verify and print the package version
  -h, --help          Show this help
  --version           Show client version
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

while (($#)); do
    case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        --version)
            printf '%s\n' "$CLIENT_VERSION"
            exit 0
            ;;
        --check)
            CHECK_ONLY=1
            shift
            ;;
        --package-url)
            [[ $# -ge 2 ]] || die "--package-url requires a URL"
            PACKAGE_URL="$2"
            PACKAGE_SHA256=""
            shift 2
            ;;
        --sha256)
            [[ $# -ge 2 ]] || die "--sha256 requires a value"
            PACKAGE_SHA256="$2"
            shift 2
            ;;
        *)
            ARGS+=("$1")
            shift
            ;;
    esac
done

if ((!CHECK_ONLY)) && [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
    die "run with sudo: curl -fsSL https://github.com/${REPO}/releases/download/${RELEASE_TAG}/install.sh | sudo bash -s -- --token '<rig-token>'"
fi

for cmd in curl sha256sum; do
    command -v "$cmd" >/dev/null 2>&1 || die "$cmd is required"
done
if ! command -v unzip >/dev/null 2>&1 && ! command -v python3 >/dev/null 2>&1; then
    die "unzip or python3 is required"
fi

TMP_DIR="$(mktemp -d)"
ZIP="$TMP_DIR/$ASSET"

printf '[rigd-install] downloading %s\n' "$PACKAGE_URL"
curl -fL --retry 3 --connect-timeout 15 -o "$ZIP" "$PACKAGE_URL" \
    || die "could not download the client package"

if [[ -n "$PACKAGE_SHA256" ]]; then
    actual="$(sha256sum "$ZIP" | awk '{print $1}')"
    [[ "$actual" == "$PACKAGE_SHA256" ]] \
        || die "SHA-256 mismatch: expected $PACKAGE_SHA256, got $actual"
    printf '[rigd-install] SHA-256 OK\n'
else
    printf '[rigd-install] warning: SHA-256 check skipped\n'
fi

if command -v unzip >/dev/null 2>&1; then
    unzip -q "$ZIP" -d "$TMP_DIR" || die "could not unpack the client package"
else
    python3 -m zipfile -e "$ZIP" "$TMP_DIR" || die "could not unpack the client package"
fi
SETUP="$TMP_DIR/opt/rigd/rigd-setup.sh"
[[ -f "$SETUP" ]] || die "invalid client package: opt/rigd/rigd-setup.sh not found"

INSTALLED_VERSION="$(tr -d '\r\n' < "$TMP_DIR/opt/rigd/VERSION")"
[[ -n "$INSTALLED_VERSION" ]] || die "invalid client package: VERSION is empty"

if ((CHECK_ONLY)); then
    printf 'client %s\n' "$INSTALLED_VERSION"
    exit 0
fi

printf '[rigd-install] installing client %s\n' "$INSTALLED_VERSION"
ASSUME_YES=0
if ((${#ARGS[@]})); then
    for arg in "${ARGS[@]}"; do
        case "$arg" in
            --yes|-y) ASSUME_YES=1 ;;
        esac
    done
fi

if ((ASSUME_YES)); then
    if ((${#ARGS[@]})); then
        bash "$SETUP" install "${ARGS[@]}"
    else
        bash "$SETUP" install
    fi
else
    if ! (exec 3<>/dev/tty) 2>/dev/null; then
        die "no terminal for interactive install; pass --token '<rig-token>' --yes"
    fi
    if ((${#ARGS[@]})); then
        bash "$SETUP" install "${ARGS[@]}" < /dev/tty
    else
        bash "$SETUP" install < /dev/tty
    fi
fi
