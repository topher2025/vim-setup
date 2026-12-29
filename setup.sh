#!/bin/bash

# Make Undo Dir
mkdir -p ~/.vim/undo

# Find Script Location and Copy vimrc
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp $SCRIPT_DIR/vimrc $HOME/.vimrc


# Clone a repository if missing, otherwise update it
install_repo() {
    local url="$1"
    local dir="$2"

    if [ -d "$dir/.git" ]; then
        git -C "$dir" pull --ff-only
    elif [ ! -e "$dir" ]; then
        git clone "$url" "$dir"
    else
        echo "Error: $dir exists but is not a Git repository."
        return 1
    fi
}

# Install Pathogen
mkdir -p "$HOME/.vim/autoload" "$HOME/.vim/bundle" "$HOME/.vim/.temp"
install_repo "https://github.com/tpope/vim-pathogen.git"  "$HOME/.vim/.temp/pathogen"
cp $HOME/.vim/.temp/pathogen/autoload/pathogen.vim $HOME/.vim/autoload/


# Install Plugins
install_repo "https://github.com/tpope/vim-surround.git"  "$HOME/.vim/bundle/surround"

install_repo "https://github.com/jiangmiao/auto-pairs.git"  "$HOME/.vim/bundle/auto-pair"

install_repo "https://github.com/airblade/vim-gitgutter.git"  "$HOME/.vim/bundle/vim-gitgutter"

install_repo "https://github.com/itchyny/lightline.vim.git"  "$HOME/.vim/bundle/lightline"

install_repo "https://github.com/altercation/vim-colors-solarized.git"  "$HOME/.vim/bundle/vim-colors-solarized"

install_repo "https://github.com/frazrepo/vim-rainbow.git"  "$HOME/.vim/bundle/vim-rainbow"

install_repo "https://github.com/prabirshrestha/asyncomplete.vim.git"  "$HOME/.vim/bundle/asyncomplete"

install_repo "https://github.com/prabirshrestha/asyncomplete-lsp.vim.git"  "$HOME/.vim/bundle/asyncomplete-lsp"

install_repo "https://github.com/prabirshrestha/vim-lsp.git"  "$HOME/.vim/bundle/vim-lsp"

install_repo "https://github.com/preservim/nerdtree.git"  "$HOME/.vim/bundle/nerdtree"


# Install LSPs
sudo npm install -g pyright
sudo npm install -g typescript typescript-language-server
sudo npm install -g vscode-langservers-extracted
sudo npm install -g bash-language-server

if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update &&
        sudo apt-get install -y clangd
elif command -v zypper >/dev/null 2>&1; then
    sudo zypper --non-interactive install clang
else
    echo "Error: Unsupported package manager."
    return 1
fi

# Clean up
sudo rm -r $HOME/.vim/.temp/
