# Symlink VIM 8
ln -sf ~/.dotfiles/vimrc ~/.vimrc

# Install VIM-Plug
[ -f ~/.vim/autoload/plug.vim ] || curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# Install Plugins
vim '+PlugInstall!' '+PlugUpdate!' '+qa!'
