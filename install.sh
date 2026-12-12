#!/usr/bin/env bash
# Sets up a new machine: installs what the configs depend on, then symlinks
# them with stow. Safe to re-run, anything already installed is skipped.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ -x /opt/homebrew/bin/brew ]]; then
  export PATH="/opt/homebrew/bin:$PATH"
fi
if ! command -v brew >/dev/null; then
  echo "Homebrew is required, install it first: https://brew.sh" >&2
  exit 1
fi

for formula in stow fzf fd bat eza starship tmux neovim git-delta git-lfs; do
  brew list --formula "$formula" >/dev/null 2>&1 || brew install "$formula"
done

clone() {
  local url="$1" dest="$2"
  if [[ -d "$dest" ]]; then
    echo "Already installed: $dest"
  else
    git clone --quiet --depth 1 "$url" "$dest"
    echo "Installed: $dest"
  fi
}

clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
clone https://github.com/zsh-users/zsh-autosuggestions.git "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
clone https://github.com/junegunn/fzf-git.sh.git "$HOME/.fzf-git.sh" # ctrl-g git keybindings
clone https://github.com/tmux-plugins/tpm.git "$HOME/.tmux/plugins/tpm"
clone https://github.com/nvm-sh/nvm.git "$HOME/.nvm"

# Create these as real directories, otherwise stow links the whole directory
# and other apps end up writing their files inside this repo.
mkdir -p "$HOME/.config/tmux"

stow --dir="$DOTFILES" --target="$HOME" .

echo "Done. Open a new terminal, then press ctrl-a I inside tmux to install its plugins."
