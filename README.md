# Dotfiles

Personal macOS configuration files for a consistent terminal experience across machines.

## What's Included

- **Zsh Configuration** (`.zshrc`, `.zprofile`) - Shell with Oh My Zsh and Powerlevel10k theme
- **Powerlevel10k** (`.p10k.zsh`) - Terminal prompt theme configuration
- **Tmux** (`.tmux.conf`) - Terminal multiplexer with vim-like keybindings
- **Git** (`.gitconfig`, `.gitignore_global`) - Git configuration with delta diff viewer
- **Brewfile** - Homebrew packages for modern CLI tools

## Features

- Modern CLI tools (bat, eza, fd, fzf, lazygit, lazydocker)
- Custom aliases for productivity
- Vim-like tmux keybindings
- Beautiful terminal prompt with Powerlevel10k
- Git delta for better diffs

## Installation

### Prerequisites

Install Homebrew first:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Quick Setup

1. Clone this repository:
```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

2. Run the installation script:
```bash
chmod +x install.sh
./install.sh
```

### Manual Installation

If you prefer to install manually:

1. Install Homebrew packages:
```bash
cd ~/dotfiles
brew bundle
```

2. Install Oh My Zsh:
```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

3. Install Powerlevel10k theme:
```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

4. Install Zsh plugins:
```bash
# zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

5. Create symlinks:
```bash
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.zprofile ~/.zprofile
ln -sf ~/dotfiles/.p10k.zsh ~/.p10k.zsh
ln -sf ~/dotfiles/.tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/.gitconfig ~/.gitconfig
ln -sf ~/dotfiles/.gitignore_global ~/.gitignore_global
```

6. Install NVM (Node Version Manager):
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
```

7. Reload your shell:
```bash
source ~/.zshrc
```

## Post-Installation

1. Configure p10k (if needed):
```bash
p10k configure
```

2. Update your Git user information in `.gitconfig`:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Customization

- Edit `.zshrc` for shell aliases and functions
- Edit `.tmux.conf` for tmux keybindings
- Run `p10k configure` to customize your prompt
- Add/remove packages in `Brewfile` as needed

## Maintenance

### Update packages:
```bash
brew update && brew upgrade
```

### Update Oh My Zsh:
```bash
omz update
```

### Backup current configs:
```bash
cd ~/dotfiles
cp ~/.zshrc .
cp ~/.p10k.zsh .
cp ~/.tmux.conf .
cp ~/.gitconfig .
git add -A
git commit -m "Update configurations"
git push
```

## License

MIT
