# vim-config

My Vim config for Linux and Windows, plus the scripts that put it in place.
I use both daily.

## Install

```bash
git clone https://github.com/aldrsze/vim-config.git ~/vim-config
~/vim-config/scripts/setup.sh
```

```powershell
git clone https://github.com/aldrsze/vim-config.git $HOME\vim-config
$HOME\vim-config\scripts\setup.ps1
```

Both are safe to run twice. Anything they replace is moved to `<name>.bak`
first.

Linux symlinks `~/.vim` to the repo, so editing the repo edits the live
config. Windows copies it to `~/vimfiles`, because symlinks there need admin rights.

## Layout

```
.vim/     vimrc, options, keybinds, plugins, lightline, colors, fzf, lsp
scripts/  setup.sh (Linux), setup.ps1 (Windows)
```

## Config

- Space as leader, `jk` to leave insert mode
- 4-space indents, absolute + relative numbers, cursor changes per mode
- Plugins cloned into `~/.vim/plugged` on first start
- lightline status line, fzf fuzzy finder, LSP, vim-indent-guides, vim-gitgutter
- tokyonight and gruvbox colorschemes

`~/.vim/plugged/` and `~/.vim/lsp/` are git-ignored since they are downloaded
on each machine.
