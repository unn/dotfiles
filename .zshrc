source ~/dotfiles/zsh/aliases
source ~/dotfiles/zsh/paths

export EDITOR=vim
export LANG=en_US.UTF-8

# Colors.
unset LSCOLORS
export CLICOLOR=1
export CLICOLOR_FORCE=1

# Don't require escaping globbing characters in zsh.
unsetopt nomatch

# If I ship a host specific rc file include it.
if [ -f ~/dotfiles/hosts/$HOST.rc ]; then
  source ~/dotfiles/hosts/$HOST.rc
fi

# If I ship a local.rc file include it (not in git).
if [ -f ~/dotfiles/hosts/local.rc ]; then
  source ~/dotfiles/hosts/local.rc
fi