#!/bin/bash

sed --in-place 's/opacity 0.9/opacity 1.0/g' ~/.config/niri/cfg/rules.kdl 2>/dev/null
noctalia msg config-set bar.default.background_opacity 1.0octalia msg config-set bar.default.background_opacity 0.90
