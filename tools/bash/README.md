# Bash — common config shared with root

Common bash configuration (`common.sh`), installed once and used by both the normal user and root.

Today it shares command history across terminals, instead of each session overwriting the history file on exit.

## What it does
- Appends commands to `~/.bash_history` rather than overwriting it.
- Increases history size.
- Removes duplicates and commands starting with a space.
- After every command, writes the current command to the history file and reloads it, so a command typed in one terminal is immediately visible in the others.

The user and root each keep their own history file (`~/.bash_history` and `/root/.bash_history`): the config is shared, not the history.

## Setup
Run as the normal user (not with `sudo`, the script asks for it):
```bash
./install.sh
```

It:
1. copies `common.sh` to `/etc/bash.common.sh`, owned by root, mode 644;
2. adds this line at the end of `~/.bashrc` and `/root/.bashrc`, if missing:
   ```bash
   [ -f /etc/bash.common.sh ] && . /etc/bash.common.sh
   ```

Open a new terminal (or `source ~/.bashrc`) to apply. For root: `sudo -i`.

It can be re-run: the file in `/etc` is updated and the line is only added once.

### Why a copy in `/etc` and not a link to the repo
Root runs whatever this file contains. A file the normal user can edit (the repo checkout) sourced by root lets anything running as the user become root. The copy in `/etc` can only be changed with `sudo`.

### Why at the end of `~/.bashrc`
Ubuntu's default `~/.bashrc` sets `HISTSIZE=1000` and `HISTFILESIZE=2000`. Sourcing the common file last overrides them. For the same reason it is not put in `/etc/bash.bashrc`, which runs **before** `~/.bashrc`.

## Change the config
Edit `common.sh` in the repo, then re-run `./install.sh`.
