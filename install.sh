#!/bin/bash

set -e

DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo "================================"
echo "Dotfiles Installation Script"
echo "================================"
echo ""

# Function to create backup
backup_file() {
    if [ -f "$1" ] || [ -L "$1" ]; then
        echo "Backing up existing $1..."
        mkdir -p "$BACKUP_DIR"
        cp -L "$1" "$BACKUP_DIR/" 2>/dev/null || true
    fi
}

# Function to create symlink
create_symlink() {
    local source="$1"
    local target="$2"

    if [ -f "$target" ] || [ -L "$target" ]; then
        backup_file "$target"
        rm -f "$target"
    fi

    echo "Creating symlink: $target -> $source"
    ln -sf "$source" "$target"
}

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ $(uname -m) == 'arm64' ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "Homebrew already installed."
fi

# Install packages from Brewfile
echo ""
echo "Installing Homebrew packages..."
cd "$DOTFILES_DIR"
brew bundle

# Install Oh My Zsh if not installed
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo ""
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo ""
    echo "Oh My Zsh already installed."
fi

# Install Powerlevel10k theme
if [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]; then
    echo ""
    echo "Installing Powerlevel10k theme..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
else
    echo ""
    echo "Powerlevel10k already installed."
fi

# Install zsh-autosuggestions plugin
if [ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions" ]; then
    echo ""
    echo "Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
else
    echo ""
    echo "zsh-autosuggestions already installed."
fi

# Install zsh-syntax-highlighting plugin
if [ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting" ]; then
    echo ""
    echo "Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
else
    echo ""
    echo "zsh-syntax-highlighting already installed."
fi

# Install NVM if not installed
if [ ! -d "$HOME/.nvm" ]; then
    echo ""
    echo "Installing NVM (Node Version Manager)..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
else
    echo ""
    echo "NVM already installed."
fi

# Create symlinks
echo ""
echo "Creating symlinks for dotfiles..."
create_symlink "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/.zprofile" "$HOME/.zprofile"
create_symlink "$DOTFILES_DIR/.p10k.zsh" "$HOME/.p10k.zsh"
create_symlink "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
create_symlink "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
create_symlink "$DOTFILES_DIR/.gitignore_global" "$HOME/.gitignore_global"

echo ""
echo "================================"
echo "Installation complete!"
echo "================================"
echo ""

if [ -d "$BACKUP_DIR" ]; then
    echo "Your original dotfiles have been backed up to: $BACKUP_DIR"
    echo ""
fi

echo "Next steps:"
echo "1. Update Git user info:"
echo "   git config --global user.name 'Your Name'"
echo "   git config --global user.email 'your.email@example.com'"
echo ""
echo "2. Restart your terminal or run: source ~/.zshrc"
echo ""
echo "3. (Optional) Configure Powerlevel10k: p10k configure"
echo ""
