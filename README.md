# Dotfiles

My personal dotfiles for Fedora Linux, featuring LazyVim configuration.

## What's Included

- **Neovim/LazyVim** - Modern Neovim configuration with lazy-loading plugins

## Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Dependencies

The install script will install these automatically on Fedora:

- `neovim` (0.9+)
- `git`
- `ripgrep` - Fast grep for telescope
- `fd-find` - Fast file finder for telescope
- `fzf` - Fuzzy finder
- `lazygit` - Terminal UI for git
- `gcc`, `make` - For compiling treesitter parsers
- `nodejs`, `npm` - For some LSP servers
- `python3`, `python3-pip` - For Python LSP support
- JetBrainsMono Nerd Font - For icons

## Manual Installation

If you prefer to install manually:

```bash
# Install dependencies
sudo dnf install neovim git ripgrep fd-find fzf lazygit gcc make nodejs npm python3

# Clone and link
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
ln -sf ~/dotfiles/nvim ~/.config/nvim

# Open nvim to install plugins
nvim
```

## Structure

```
dotfiles/
├── nvim/                    # Neovim configuration
│   ├── init.lua
│   ├── lazy-lock.json       # Locked plugin versions
│   └── lua/
│       ├── config/          # LazyVim config overrides
│       └── plugins/         # Custom plugin specs
├── install.sh               # Installation script
└── README.md
```

## Adding More Configs

To add more configurations (e.g., zsh, tmux):

1. Copy the config to this repo: `cp -r ~/.config/tmux ~/dotfiles/tmux`
2. Add symlink creation to `install.sh`
3. Commit and push

## Updating

After making changes to your config:

```bash
cd ~/dotfiles
git add .
git commit -m "Update nvim config"
git push
```

## On a New Machine

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh  # Choose option 1 for full install
```
