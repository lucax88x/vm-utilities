#!/bin/bash

# Ensure ~/bin directory exists
if [ ! -d "$HOME/bin" ]; then
  mkdir -p "$HOME/bin"
fi

# Check if nvim-headless symlink already exists
if [ ! -L "$HOME/bin/nvim-headless" ]; then
  # Create symlink to nvim as nvim-headless
  ln -s "$HOME/repos/vm/nvim-headless.sh" "$HOME/bin/nvim-headless"
  echo "created symlink for nvim-headless in ~/bin"
else
  echo "nvim-headless symlink already exists in ~/bin"
fi
