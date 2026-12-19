# Neovim Configuration

Personal Neovim configuration based on [LazyVim](https://www.lazyvim.org/).

## Prerequisites

```bash
brew install neovim ripgrep lazygit
```

## Managed Linux: opt-in offline profile

Only if IT allows alternate editor startup, use an approved Neovim >= 0.9.
From this directory (no install; do **not** copy the whole repo into your
normal config or run bare nvim to test it):

```bash
NVIM_APPNAME=nvim-work nvim --clean -u "$PWD/corporate/init.lua" --noplugin -i NONE -n -- README.md
bash corporate/test.sh
```

This loads only the standalone file, not the normal LazyVim bootstrap.
Space+w saves, Space+q quits, Space+ff starts :find, Ctrl+h/j/k/l move
between splits. No modelines, third-party plugins, automatic updates, LSP
installers, persistent undo, swap or ShaDa; save often (no crash recovery).
Neovim can create normal state/log directories under nvim-work. This is
not a sandbox: don't execute commands from untrusted files. It does not
replace a mandatory managed editor setup. Quit to stop using this profile.

Local regression: Debian Linux x86_64, Neovim 0.11.5, disposable HOME with
existing init/plugin sentinels, blocked git/curl/wget/sudo, modeline and a
file with spaces: startup, mappings and write passed. Exit 77 = no nvim.
