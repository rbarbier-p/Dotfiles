#!/bin/bash

# Dotfiles installation script for Fedora
# This script installs dependencies and symlinks configurations

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== Dotfiles Installation Script ==="
echo "Dotfiles directory: $DOTFILES_DIR"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_status() {
	echo -e "${GREEN}[+]${NC} $1"
}

print_warning() {
	echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
	echo -e "${RED}[-]${NC} $1"
}

# Check if running on Fedora
if [ -f /etc/fedora-release ]; then
	print_status "Detected Fedora Linux"
else
	print_warning "This script is optimized for Fedora. Some commands may not work on other distros."
fi

# Install system dependencies
install_dependencies() {
	print_status "Installing system dependencies..."

	sudo dnf install -y \
		neovim \
		git \
		ripgrep \
		fd-find \
		fzf \
		gcc \
		gcc-c++ \
		make \
		unzip \
		curl \
		wget \
		nodejs \
		npm \
		python3 \
		python3-pip \
		lazygit \
		2>/dev/null || true

	print_status "System dependencies installed!"
}

# Install Nerd Font (optional but recommended for icons)
install_nerd_font() {
	print_status "Installing JetBrainsMono Nerd Font..."

	FONT_DIR="$HOME/.local/share/fonts"
	mkdir -p "$FONT_DIR"

	if [ ! -f "$FONT_DIR/JetBrainsMonoNerdFont-Regular.ttf" ]; then
		curl -fLo "/tmp/JetBrainsMono.zip" \
			https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/JetBrainsMono.zip
		unzip -o /tmp/JetBrainsMono.zip -d "$FONT_DIR"
		rm /tmp/JetBrainsMono.zip
		fc-cache -fv
		print_status "Nerd Font installed!"
	else
		print_status "Nerd Font already installed."
	fi
}

# Backup existing config
backup_config() {
	if [ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
		BACKUP_DIR="$HOME/.config/nvim.backup.$(date +%Y%m%d_%H%M%S)"
		print_warning "Backing up existing nvim config to $BACKUP_DIR"
		mv "$HOME/.config/nvim" "$BACKUP_DIR"
	fi
}

# Create symlinks
create_symlinks() {
	print_status "Creating symlinks..."

	mkdir -p "$HOME/.config"

	# Remove existing symlink if it exists
	if [ -L "$HOME/.config/nvim" ]; then
		rm "$HOME/.config/nvim"
	fi

	# Create nvim symlink
	ln -sf "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
	print_status "Linked: ~/.config/nvim -> $DOTFILES_DIR/nvim"
}

# Main installation
main() {
	echo ""
	echo "What would you like to install?"
	echo "1) Full installation (dependencies + fonts + symlinks)"
	echo "2) Only create symlinks (configs already set up)"
	echo "3) Only install dependencies"
	echo "4) Exit"
	echo ""
	read -p "Enter your choice [1-4]: " choice

	case $choice in
	1)
		install_dependencies
		install_nerd_font
		backup_config
		create_symlinks
		;;
	2)
		backup_config
		create_symlinks
		;;
	3)
		install_dependencies
		install_nerd_font
		;;
	4)
		echo "Exiting..."
		exit 0
		;;
	*)
		print_error "Invalid choice"
		exit 1
		;;
	esac

	echo ""
	print_status "Installation complete!"
	echo ""
	echo "Next steps:"
	echo "  1. Open nvim to let Lazy.nvim install plugins"
	echo "  2. Run :checkhealth in nvim to verify everything works"
	echo "  3. Configure your terminal to use a Nerd Font"
	echo ""
}

main
