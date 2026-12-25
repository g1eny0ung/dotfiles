#!/bin/zsh -f
set -eu

if (( $# > 1 )) || [[ ${1:-} != (""|--check) ]]; then
  print -u2 "Usage: $0 [--check]"
  exit 2
fi

repo=${0:A:h}
mode=${1:-}
nvim_dir=${XDG_CONFIG_HOME:-$HOME/.config}/nvim
failed=0

link_config() {
  local src=$1 dest=$2
  if [[ -L $dest && $dest -ef $src ]]; then
    print "OK       $dest"
  elif [[ -e $dest || -L $dest ]]; then
    print -u2 "Conflict $dest (kept existing file or link)"
    failed=1
  elif [[ $mode == --check ]]; then
    print -u2 "Missing  $dest"
    failed=1
  else
    mkdir -p "${dest:h}"
    ln -s "$src" "$dest"
    print "Linked   $dest"
  fi
}

link_config "$repo/.zshrc" "${ZDOTDIR:-$HOME}/.zshrc"
if [[ -e $nvim_dir/init.lua || -L $nvim_dir/init.lua ]]; then
  print -u2 "Conflict $nvim_dir/init.lua (kept existing Neovim configuration)"
  failed=1
else
  link_config "$repo/.config/nvim/init.vim" "$nvim_dir/init.vim"
fi
exit $failed
