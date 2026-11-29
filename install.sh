#!/usr/bin/env bash
# Installs the latest Petrix release on Fedora: checks/installs runtime deps,
# downloads the tarball, verifies its checksum, and puts the binary on PATH.
set -euo pipefail

REPO="anggaaaaaaaaaaar/petrix-release"
BIN_DIR="${HOME}/.local/bin"
DEPS=(gtk3 webkit2gtk4.1 libappindicator-gtk3)

if [ ! -f /etc/fedora-release ]; then
  echo "Warning: this script targets Fedora. Continuing anyway." >&2
fi

missing=()
for pkg in "${DEPS[@]}"; do
  rpm -q "$pkg" >/dev/null 2>&1 || missing+=("$pkg")
done
if [ "${#missing[@]}" -gt 0 ]; then
  echo "Installing missing dependencies: ${missing[*]}"
  sudo dnf install -y "${missing[@]}"
else
  echo "Runtime dependencies already installed."
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"

echo "Fetching latest release info..."
asset_url="$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
  | grep -o '"browser_download_url": *"[^"]*linux-x86_64\.tar\.gz"' \
  | head -1 | cut -d'"' -f4)"
if [ -z "$asset_url" ]; then
  echo "Could not find a linux-x86_64 tarball in the latest release." >&2
  exit 1
fi
tarball="$(basename "$asset_url")"

echo "Downloading $tarball..."
curl -fsSLO "$asset_url"
curl -fsSLO "${asset_url}.sha256"
sha256sum -c "${tarball}.sha256"

tar xzf "$tarball"
dir="${tarball%.tar.gz}"
mkdir -p "$BIN_DIR"
install -Dm755 "$dir/petrix" "$BIN_DIR/petrix"

echo "Installed to $BIN_DIR/petrix"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note: $BIN_DIR is not on your PATH. Add it to your shell profile." ;;
esac
echo "Run 'petrix' to start, or 'petrix hooks install claude-code' to connect Claude Code."
