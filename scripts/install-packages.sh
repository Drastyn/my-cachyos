#!/usr/bin/env bash

sudo pacman -Syu --needed - <packages/official.txt

yay -S --needed - <packages/aur.txt
