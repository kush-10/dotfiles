# Dotfiles

## Files:

- `.git`: Git metadata directory for this repo.
- `.greeting`: Custom greeting text/config.
- `.mytheme.omp.json`: oh-my-posh theme configuration.
- `.tmux.conf`: tmux configuration.
- `.zshrc.mac`: zsh shell configuration for macOS.
- `.zshrc.linux`: zsh shell configuration for Linux.
- `ghostty.config`: Ghostty terminal configuration (copied to `~/Library/Application Support/com.mitchellh.ghostty/config`).
- `nvim/`: Neovim configuration.
- `tmux-sessionizer`: tmux sessionizer script (copied to `~/.local/bin`) [Orginal File](https://github.com/ThePrimeagen/tmux-sessionizer).
- `tmux-sessionizer.conf`: tmux sessionizer config (symlinked to `~/.config/tmux-sessionizer/`).
- `tmux-ssh-host`: prints the ssh target of a tmux pane for the status bar (copied to `~/.local/bin`).
- `karabiner.json`: Karabiner-Elements complex modifications JSON (includes UK layout fixes).

## Scripts:

- `scripts/ln_cp_files.sh`: Symlink dotfiles and copy app configs/scripts into place.
- `scripts/install_zsh_tools.sh`: Install Oh My Zsh, zsh-autosuggestions, fzf, and oh-my-posh.

## Tmux

Press `Ctrl-a`, then `Shift-s` for tmux's built-in session/window chooser.
Press `Ctrl-s` for SessionX fuzzy session search (no prefix).
Press `Ctrl-a`, then `r` to reload the config.
Press `Ctrl-a`, then `Shift-o` to check whether opencode runs on `kushs-server` (needs the SSH connection).

SessionX requires `fzf` >= 0.53 and `bat`. Install TPM once:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Reload the config, then press `Ctrl-a`, then `Shift-i` to install plugins.

## MacOS Apps:

- _Ghostty.app_ - Terminal
- _Karabiner_ - Keyboard Mapping
- _Alfred_ - Better Spolight Search
- _AeroSpace_ - Mac i3 Window Manager
