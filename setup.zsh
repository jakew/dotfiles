# End the script on first failure.
set -e
set -x

# Setup assumes the git repository is located at ~/.dotfiles

# Brew is the macOS package manager.
# Required for the setup to use brew and brewfiles.

# Check if brew is installed:
if ! type brew > /dev/null; then
    # Install brew (via brew.sh)
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Tip: use `brew list python@3.9 &>/dev/null || brew install python@3.9;` to
    # ensure the package is only installed once. Or, just use a brewfile.
fi

# Update brew.
brew update || exit 1

# Install Common Tools
brew bundle install

# Install specific tools.
#
# We save the list of Brewfiles to install at ~/.local.brewfile-list.
# Here's an example ~/.local.brewfile-list:
#
#     cursor
#     docker
#     go
#     golang
if [ -f ~/.local.brewfile-list ]; then
  while read -r brewfile; do
    brew bundle install --file="$brewfile"
  done < ~/.local.brewfile-list
fi

# Install local tools if ~/.local.Brewfile exists.
if [ -f ~/.local.Brewfile ]; then
  brew bundle install --file=~/.local.Brewfile
fi

# Read setup files
for file in ~/.dotfiles/setup.d/*; do
  source $file; 
done

fastfetch
