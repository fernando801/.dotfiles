# Dotfiles

Personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

This repository mirrors paths relative to `$HOME`. Running `stow` from this directory creates symlinks from your home folder back to the files in this repo.

## Setup

Install [Homebrew](https://brew.sh), then clone the repository into your home folder and run the install script:

```sh
git clone https://github.com/fernando801/.dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh
```

The script is safe to re-run. It skips anything already installed and takes care of:

- Command line tools: stow, fzf, fd, bat, eza, starship, tmux, neovim, git-delta, git-lfs
- [oh-my-zsh](https://github.com/ohmyzsh/ohmyzsh) with the autosuggestions and syntax highlighting plugins
- [fzf-git.sh](https://github.com/junegunn/fzf-git.sh), the `ctrl-g` keybindings to explore git objects
- [tpm](https://github.com/tmux-plugins/tpm), the tmux plugin manager (press `ctrl-a` `I` inside tmux to install the plugins)
- [nvm](https://github.com/nvm-sh/nvm)
- Symlinking the dotfiles with `stow`

To only apply the dotfiles:

```sh
cd ~/.dotfiles
stow --target="$HOME" .
```

If `stow` reports conflicts, it means a file or directory already exists at the target path in `$HOME`. Move or back up the existing file, then run the `stow` command again.

## Adding A New Dotfile

Add new dotfiles to this repository using the same path they should have in `$HOME`.

For a file directly in your home folder:

```sh
mv ~/.vimrc ~/.dotfiles/.vimrc
cd ~/.dotfiles
stow --target="$HOME" .
```

For a file inside a config directory, keep the same relative path:

```sh
mkdir -p ~/.dotfiles/.config/nvim
mv ~/.config/nvim/init.lua ~/.dotfiles/.config/nvim/init.lua
cd ~/.dotfiles
stow --target="$HOME" .
```

Then commit the new dotfile:

```sh
git add .
git commit -m "Add new dotfile"
```
