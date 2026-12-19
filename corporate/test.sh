#!/usr/bin/env bash
# Requires Linux and a locally approved Neovim >= 0.9. No downloads.
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
editor=$(type -P nvim) || { echo 'SKIP: nvim not installed' >&2; exit 77; }
sandbox=$(mktemp -d)
trap 'rm -rf -- "$sandbox"' EXIT
cd "$sandbox"
mkdir -p home/.config/{nvim,nvim-work/plugin} bin
echo 'throw "unexpected user init"' >home/.config/nvim/init.vim
echo 'throw "unexpected plugin"' >home/.config/nvim-work/plugin/sentinel.vim
echo 'throw "unexpected project config"' >.exrc
for tool in git curl wget sudo; do
  printf '%s\n' '#!/bin/sh' 'touch "$HOME/attempted"; exit 1' >"bin/$tool"
  chmod +x "bin/$tool"
done
printf 'test\n# vim: set ts=7:\n' >'fixture file.txt'
cp "$here/init.lua" "test init.lua"
env -i HOME="$PWD/home" PATH="$PWD/bin:/usr/bin:/bin" NVIM_APPNAME=nvim-work \
  timeout 10 "$editor" --headless --clean -u "$PWD/test init.lua" --noplugin -i NONE -n \
  +'lua if vim.v.errmsg ~= "" or not vim.g.corporate_offline or package.loaded.lazy or vim.o.loadplugins or vim.o.exrc or vim.bo.modeline or vim.bo.swapfile or vim.bo.tabstop ~= 2 or vim.fn.maparg(" w","n")=="" then vim.cmd("cquit 1") end' \
  +'normal! Goedited' +write +qa -- 'fixture file.txt'
grep -qx edited 'fixture file.txt'
test ! -e home/attempted
test ! -e home/.local/share/nvim-work/lazy
echo 'PASS: offline startup, config isolation, modeline, mappings and write'
