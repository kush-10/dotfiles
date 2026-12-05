#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dotfiles_dir="$(cd "$script_dir/.." && pwd)"

os_name="$(uname -s)"
case "$os_name" in
  Darwin)
    src="$dotfiles_dir/.zshrc.mac"
    ;;
  Linux)
    src="$dotfiles_dir/.zshrc.linux"
    ;;
  *)
    echo "Unsupported OS: $os_name" >&2
    exit 1
    ;;
 esac

ln -snf "$src" "$HOME/.zshrc"

# Also link shared files used by the zshrcs.
if [ -f "$dotfiles_dir/.mytheme.omp.json" ]; then
  ln -snf "$dotfiles_dir/.mytheme.omp.json" "$HOME/.mytheme.omp.json"
fi

if [ -f "$dotfiles_dir/.tmux.conf" ]; then
  ln -snf "$dotfiles_dir/.tmux.conf" "$HOME/.tmux.conf"
fi

if [ -d "$dotfiles_dir/nvim" ]; then
  mkdir -p "$HOME/.config"
  ln -snf "$dotfiles_dir/nvim" "$HOME/.config/nvim"
fi

if [ -f "$dotfiles_dir/tmux-sessionizer" ]; then
  mkdir -p "$HOME/.local/bin"
  cp -f "$dotfiles_dir/tmux-sessionizer" "$HOME/.local/bin/tmux-sessionizer"
  chmod +x "$HOME/.local/bin/tmux-sessionizer"
fi

if [ -f "$dotfiles_dir/tmux-ssh-host" ]; then
  mkdir -p "$HOME/.local/bin"
  cp -f "$dotfiles_dir/tmux-ssh-host" "$HOME/.local/bin/tmux-ssh-host"
  chmod +x "$HOME/.local/bin/tmux-ssh-host"
fi

if [ -f "$dotfiles_dir/karabiner.json" ]; then
  mkdir -p "$HOME/.config/karabiner/assets/complex_modifications/"
  ln -snf "$dotfiles_dir/karabiner.json" "$HOME/.config/karabiner/assets/complex_modifications/karabiner.json"
fi

if [ -f "$dotfiles_dir/tmux-sessionizer.conf" ]; then
  mkdir -p "$HOME/.config/tmux-sessionizer"
  ln -snf "$dotfiles_dir/tmux-sessionizer.conf" "$HOME/.config/tmux-sessionizer/tmux-sessionizer.conf"
fi

if [ -f "$dotfiles_dir/ghostty.config" ]; then
  mkdir -p "$HOME/Library/Application Support/com.mitchellh.ghostty"
  cp -f "$dotfiles_dir/ghostty.config" "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
fi

if [ -f "$dotfiles_dir/.aerospace.toml" ]; then
  ln -snf "$dotfiles_dir/.aerospace.toml" "$HOME/.aerospace.toml"
fi

echo "Linked all files to dirs"
