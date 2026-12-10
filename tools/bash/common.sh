# Common bash config, shared by the user and root.
# Installed to /etc/bash.common.sh by install.sh and sourced at the end of ~/.bashrc.

# Interactive shells only
[[ $- == *i* ]] || return

# Append commands to history instead of overwriting the file
shopt -s histappend

# History size
HISTSIZE=100000
HISTFILESIZE=200000

# Avoid duplicates and commands starting with a space
HISTCONTROL=ignoreboth:erasedups

# On every command:
# - append the current command to ~/.bash_history
# - reload history from ~/.bash_history
# The guard avoids adding it twice when the file is sourced again.
case ";${PROMPT_COMMAND};" in
  *"history -a; history -n"*) ;;
  *) PROMPT_COMMAND="history -a; history -n${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac
