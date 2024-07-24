# Symlink our Zsh file
ln -sf ~/.dotfiles/zshrc ~/.zshrc

# Install Oh-My-ZSH
[ -d ~/.oh-my-zsh ] || sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Symlink P10K
ln -sf ~/.dotfiles/p10k.zsh ~/.p10k.zsh

# ZSH Highlighting
[ -d ~/.oh-my-zsh/custom ] || git clone https://github.com/zsh-users/zsh-completions ${ZSH_CUSTOM:=~/.oh-my-zsh/custom}/plugins/zsh-completions