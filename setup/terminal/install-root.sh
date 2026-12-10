#!/usr/bin/env bash
# Gives root the same Starship prompt as the normal user:
# root-owned copies of starship.toml and maven-version.sh in /root/.config,
# and `starship init` in /root/.bashrc.
# Run as the normal user (not with sudo): it asks for sudo when needed.
# Safe to re-run: the files are updated and the init line is only added once.
set -euo pipefail

if ((EUID == 0)); then
  echo "Run as your normal user, not root: the script uses sudo itself." >&2
  exit 1
fi

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Root-owned copies: root must never run files the user can edit
# (Starship runs the custom.* commands and sources maven-version.sh)
sudo install -D -o root -g root -m 644 "$here/starship.toml" /root/.config/starship.toml
sudo install -D -o root -g root -m 644 "$here/maven-version.sh" /root/.config/starship/maven-version.sh
echo "Installed /root/.config/starship.toml and /root/.config/starship/maven-version.sh"

if sudo grep -q 'starship init bash' /root/.bashrc; then
  echo "/root/.bashrc already starts Starship"
else
  printf '\n# Starship prompt (homelab setup/terminal)\neval "$(starship init bash)"\n' | sudo tee -a /root/.bashrc > /dev/null
  echo "Added starship init to /root/.bashrc"
fi

echo
echo "Open a new root shell (sudo -i) to apply."
