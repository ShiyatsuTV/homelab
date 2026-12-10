#!/usr/bin/env bash
# Installs common.sh to /etc/bash.common.sh and sources it from the user's and root's ~/.bashrc.
# Run as the normal user (not with sudo): it asks for sudo when needed.
# Safe to re-run: the file is updated and the source line is only added once.
set -euo pipefail

if ((EUID == 0)); then
  echo "Run as your normal user, not root: the script uses sudo itself." >&2
  exit 1
fi

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"
dest=/etc/bash.common.sh
line="[ -f $dest ] && . $dest"

# Root-owned copy: root must never source a file the user can edit
sudo install -o root -g root -m 644 "$src" "$dest"
echo "Installed $dest"

if grep -qxF "$line" ~/.bashrc; then
  echo "~/.bashrc already sources $dest"
else
  printf '\n# Common bash config (homelab tools/bash)\n%s\n' "$line" >> ~/.bashrc
  echo "Added source line to ~/.bashrc"
fi

if sudo grep -qxF "$line" /root/.bashrc; then
  echo "/root/.bashrc already sources $dest"
else
  printf '\n# Common bash config (homelab tools/bash)\n%s\n' "$line" | sudo tee -a /root/.bashrc > /dev/null
  echo "Added source line to /root/.bashrc"
fi

echo
echo "Open a new terminal (or 'source ~/.bashrc') to apply."
