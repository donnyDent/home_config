#!/bin/bash

set -e

shopt -s dotglob && echo "enabling dotfiles"
files=(*)
shopt -u dotglob && echo "disabling dotfiles found files = ${files}"
for file in "${files[@]}"; do
    if [[ $file == .* ]]; then  
        ln -s ~/$file $file && echo " creating link of file = $file"
    fi
done

exit 0
