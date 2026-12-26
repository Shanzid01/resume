#!/usr/bin/env bash
# Installs the Typst CLI into ~/.local/bin (Linux x86_64 and macOS).
set -euo pipefail

version="${TYPST_VERSION:-0.15.1}"
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) target="x86_64-unknown-linux-musl" ;;
  Linux-aarch64) target="aarch64-unknown-linux-musl" ;;
  Darwin-arm64) target="aarch64-apple-darwin" ;;
  Darwin-x86_64) target="x86_64-apple-darwin" ;;
  *) echo "Unsupported platform: $(uname -s)-$(uname -m)" >&2; exit 1 ;;
esac

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -sSL "https://github.com/typst/typst/releases/download/v${version}/typst-${target}.tar.xz" -o "$tmp/typst.tar.xz"
tar -xf "$tmp/typst.tar.xz" -C "$tmp"
mkdir -p "$HOME/.local/bin"
install -m 0755 "$tmp/typst-${target}/typst" "$HOME/.local/bin/typst"
"$HOME/.local/bin/typst" --version
