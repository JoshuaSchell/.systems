#!/bin/bash
# Set up a fresh machine and do its first build. A Mac also gets command line
# tools, Homebrew and Nix (Lix) first.
# Usage: ./install.sh <host>    where <host> is a folder in hosts/
# Finished steps are skipped, so it is safe to run again if something fails.
set -euo pipefail
cd "$(dirname "$0")"

host="${1:-}"
config="hosts/$host/default.nix"
nix=/nix/var/nix/profiles/default/bin/nix

if [[ ! -f "$config" ]]; then
  echo "Usage: ./install.sh <host>, one of:" hosts/*/
  exit 1
fi

# NixOS already has everything it needs to build.
if ! grep -q 'hostPlatform = ".*-darwin"' "$config"; then
  sudo nixos-rebuild switch --flake ".#$host"
  exit
fi

# Command line tools
if ! xcode-select -p &>/dev/null; then
  xcode-select --install
  until xcode-select -p &>/dev/null; do sleep 5; done
fi

# Homebrew
if [[ ! -x /opt/homebrew/bin/brew ]]; then
  installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  sudo -v
  NONINTERACTIVE=1 /bin/bash -c "$installer"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
fi

# Nix
if [[ ! -x "$nix" ]]; then
  curl -fsSL https://install.lix.systems/lix | sh -s -- install --no-confirm
fi

# First build
sudo "$nix" run nix-darwin/master#darwin-rebuild -- switch --flake ".#$host"
