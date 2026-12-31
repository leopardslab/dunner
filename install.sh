#!/bin/sh
# Install Dunner from the latest GitHub release.
#
#   curl -fsSL https://raw.githubusercontent.com/leopardslab/dunner/master/install.sh | sh
#
# It checks the SHA-256 checksum, installs to ~/.local/bin and never uses sudo.
#
# Settings (environment variables):
#   DUNNER_INSTALL_DIR  where to put the binary (default: ~/.local/bin)
#   DUNNER_BASE_URL     where to download from (for mirrors and testing)

set -eu

REPO_URL="https://github.com/leopardslab/dunner"

die() {
  printf 'dunner install: %s\n' "$*" >&2
  exit 1
}

build_hint() {
  printf 'You can build from source instead: %s#readme\n' "$REPO_URL" >&2
}

# Prints the release file name for this computer, for example dunner_linux_arm64.tar.gz.
asset_name() {
  os=$(uname -s)
  arch=$(uname -m)
  # A terminal running under Rosetta on an Apple chip reports x86_64.
  if [ "$os" = Darwin ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null || true)" = 1 ]; then
    arch=arm64
  fi
  case "$os $arch" in
    "Linux x86_64") echo dunner_linux_x86_64.tar.gz ;;
    "Linux aarch64" | "Linux arm64") echo dunner_linux_arm64.tar.gz ;;
    "Darwin arm64") echo dunner_darwin_arm64.tar.gz ;;
    *) return 1 ;;
  esac
}

# download URL FILE
download() {
  if command -v curl >/dev/null 2>&1; then
    case "$1" in
      https://*) curl -fsSL --proto '=https' --retry 3 -o "$2" "$1" ;;
      *) curl -fsSL -o "$2" "$1" ;;
    esac
  elif command -v wget >/dev/null 2>&1; then
    wget -q -O "$2" "$1"
  else
    die "please install curl or wget first"
  fi
}

sha256_of() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | cut -d ' ' -f 1
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | cut -d ' ' -f 1
  else
    die "cannot check the download: sha256sum or shasum is needed"
  fi
}

main() {
  base=${DUNNER_BASE_URL:-$REPO_URL/releases/latest/download}
  dir=${DUNNER_INSTALL_DIR:-${HOME:?HOME is not set}/.local/bin}

  asset=$(asset_name) || {
    build_hint
    die "there is no ready-made binary for $(uname -s) $(uname -m)"
  }

  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  trap 'exit 1' HUP INT TERM

  echo "Downloading $asset"
  if ! download "$base/checksums.txt" "$tmp/checksums.txt"; then
    printf 'No download was found. Dunner 3.x may not be released yet, or the network failed.\n' >&2
    build_hint
    die "could not download $base/checksums.txt"
  fi
  download "$base/$asset" "$tmp/$asset" || die "could not download $base/$asset"

  want=$(awk -v name="$asset" '$2 == name { print $1 }' "$tmp/checksums.txt")
  [ -n "$want" ] || die "checksums.txt has no entry for $asset. Nothing was installed."
  got=$(sha256_of "$tmp/$asset")
  [ "$got" = "$want" ] || die "checksum mismatch for $asset. Nothing was installed."

  tar -xzf "$tmp/$asset" -C "$tmp" dunner || die "could not unpack $asset"
  chmod 755 "$tmp/dunner"
  version=$("$tmp/dunner" version) || {
    build_hint
    die "the downloaded binary does not run here (Linux needs glibc 2.34 or newer)"
  }

  mkdir -p "$dir"
  # Copy next to the target, then rename, so an old binary is never half written.
  cp "$tmp/dunner" "$dir/.dunner.new"
  mv -f "$dir/.dunner.new" "$dir/dunner"

  echo "Installed dunner $version to $dir/dunner"
  # The printed line must keep a literal $PATH.
  # shellcheck disable=SC2016
  case ":$PATH:" in
    *":$dir:"*) ;;
    *) printf 'Add it to your PATH:\n  export PATH="%s:$PATH"\n' "$dir" ;;
  esac
  command -v docker >/dev/null 2>&1 || echo "Note: Dunner needs Docker to run tasks."
}

# Everything runs from here, so a half downloaded script does nothing.
main "$@"
