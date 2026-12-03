#!/usr/bin/env bash

awww img --transition-type wipe --transition-angle 30 $1 

# sleep 0.5

export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"

matugen image $1 --source-color-index 0 

ln -sf $1 ~/.config/hypr/curback 
