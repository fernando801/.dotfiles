# Dotfiles

Personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

This repository mirrors paths relative to `$HOME`. Running `stow` from this directory creates symlinks from your home folder back to the files in this repo.

## Setup

Install GNU Stow if it is not already available:

```sh
brew install stow
```

Clone the repository into your home folder:

```sh
git clone git@github.com:fernando801/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Apply the dotfiles:

```sh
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
