#!/bin/sh
# Download the exact upstream release into a new user-owned directory; verify its published checksum.
set -eu
ver=0.0.26
case "$(uname -sm)" in
  'Darwin arm64') host=macos-arm64;;
  'Linux x86_64') host=linux-x86_64;;
  'Linux aarch64') host=linux-arm64;;
  *) echo 'Unsupported Blood prebuilt platform' >&2; exit 2;;
esac
: "${HOME:?HOME is required}"
dest="$HOME/.local/blood-$ver"
if [ -e "$dest" ] || [ -L "$dest" ]; then echo "Refusing to replace $dest" >&2; exit 2; fi
mkdir -p "$HOME/.local"
tmp=$(mktemp -d "$HOME/.local/blood-install.XXXXXX")
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
archive="blood-$ver-$host.tar.gz"
base="https://github.com/anomalyco/blood/releases/download/v$ver"
curl -fsSL --retry 2 "$base/$archive" -o "$tmp/$archive"
curl -fsSL --retry 2 "$base/SHA256SUMS.txt" -o "$tmp/SHA256SUMS.txt"
(cd "$tmp"; grep "  $archive\$" SHA256SUMS.txt > check.sha256; if command -v sha256sum >/dev/null 2>&1; then sha256sum -c check.sha256; else shasum -a 256 -c check.sha256; fi)
mkdir "$tmp/install"
tar -xzf "$tmp/$archive" -C "$tmp/install"
test -x "$tmp/install/blood"
test -s "$tmp/install/std-store/sysroot.k2"
"$tmp/install/blood" --version
mv "$tmp/install" "$dest"
printf 'Installed. Run: export PATH="%s:$PATH"\n' "$dest"
