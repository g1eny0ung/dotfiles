#!/bin/zsh -f
set -u
repo=${0:A:h}
failed=0

problem() {
  print -u2 "Check    $*"
  failed=1
}

"$repo/install.sh" --check || failed=1
for file in "$repo"/{.zshrc,install.sh,doctor.sh} "$HOME/.zshrc.local"; do
  [[ -f $file ]] || continue
  /bin/zsh -fn "$file" || problem "Invalid syntax in $file"
done

omz=${ZSH:-$HOME/.oh-my-zsh}
[[ -r $omz/oh-my-zsh.sh ]] || problem "Install Oh My Zsh at $omz"
plugins=(git z)
[[ ${TERM_PROGRAM:-} == WarpTerminal ]] || plugins+=(zsh-autosuggestions)
for plugin in $plugins; do
  [[ -r $omz/plugins/$plugin/$plugin.plugin.zsh ]] || problem "Missing Oh My Zsh plugin: $plugin"
done

for tool in brew git nvim node pnpm python3 ruby kubectl; do
  if (( $+commands[$tool] )); then
    print "Found    $tool -> $commands[$tool]"
  else
    problem "$tool is missing from PATH"
  fi
done
if [[ -n ${HOMEBREW_PREFIX:-} && ${commands[python3]:-} == /usr/bin/python3 ]]; then
  problem "Using macOS Python. Check python@3.14 and reload Zsh."
fi

for dir in ${(u)path}; do
  if [[ $dir == "$HOME"/* || $dir == "${HOMEBREW_PREFIX:-/opt/homebrew}"/* ]]; then
    [[ -d $dir ]] || problem "Missing PATH directory: $dir"
  fi
done

data=${XDG_DATA_HOME:-$HOME/.local/share}/nvim
[[ -r $data/site/autoload/plug.vim ]] || problem "Install vim-plug in $data/site/autoload"
for plugin in gruvbox vim-airline vim-gitgutter vim-json; do
  [[ -d $data/plugged/$plugin ]] || problem "Missing $plugin. Run :PlugInstall in Neovim."
done

(( failed )) || print "All checks passed."
exit $failed
