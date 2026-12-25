# dotfiles

My macOS setup for Zsh and Neovim.

## Setup

From the repository root, install [Homebrew](https://brew.sh/) packages and
link the Zsh and Neovim configs.

```sh
brew bundle install --no-upgrade
./install.sh
```

The installer runs without sudo. It links `~/.zshrc` and
`~/.config/nvim/init.vim`, respecting `ZDOTDIR` and `XDG_CONFIG_HOME`.
Running it again is safe. It reports conflicts and leaves existing files,
unrelated symlinks and Neovim setups with `init.lua` untouched.
Use `./install.sh --check` to inspect links without changing them.

Install [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) at `~/.oh-my-zsh`,
keeping the linked `.zshrc`. A plain Git clone works on a fresh machine.

```sh
git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

Install [vim-plug](https://github.com/junegunn/vim-plug#neovim) for Neovim
and run `:PlugInstall`. Open a new terminal in this directory and run
`./doctor.sh` to check links, shell syntax, tools, PATH and plugins.
Use `brew bundle check --no-upgrade` to check the full Brewfile.

## Zsh

- Warp supplies its own suggestions. Other terminals use the
  `zsh-autosuggestions` plugin bundled with Oh My Zsh.
- The shell prefers Homebrew Python 3.14 and Node 24 on Apple Silicon.
  Active Python environments take precedence.
- Use `~/.zshrc.local` for machine-specific overrides. It loads last.
  Run `source_zshrc` to reload paths and aliases. Open a new shell after
  changing Oh My Zsh plugins or themes.
- `k` uses the kubectl completions installed by Homebrew. `dkrc` runs
  `docker compose`. `brew_UG` updates Homebrew and upgrades packages
  without prompting.

## Neovim

The leader is `,`. Use `jk` to leave insert or visual mode, `,ev` to edit
the config and `,sv` to reload it. Customize the `@@` email abbreviation in
[`init.vim`](.config/nvim/init.vim). EditorConfig support comes from Neovim.

## Prettier

Copy [`.prettierrc`](.prettierrc) into projects that should use these
formatting preferences.

## License

MIT &copy; [g1eny0ung](https://github.com/g1eny0ung)
