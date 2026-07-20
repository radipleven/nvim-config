# nvim-config

My personal [AstroNvim](https://github.com/AstroNvim/AstroNvim) configuration (v6+).

## Prerequisites: install Neovim (0.10+)

AstroNvim needs a current Neovim. Do **not** use `apt install neovim` on
Debian/Ubuntu — the packaged version is too old, and a partial manual install
can leave Neovim without its runtime (symptom: `module 'vim.uri' not found`,
`Can't open .../syntax/syntax.vim`).

Install from the official tarball so the binary and its `share/nvim/runtime`
stay together:

```shell
cd /tmp
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Verify before continuing:

```shell
which nvim            # /usr/local/bin/nvim
nvim --version | head -1
nvim --clean          # opens with no errors; :q to exit
```

Note: this manual install does not auto-update. Re-run the tarball steps to
upgrade; apt/dnf will not manage it.

## Back up any existing nvim config

```shell
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

## Clone this repo

```shell
git clone git@github.com:radipleven/nvim-config.git ~/.config/nvim
```

## Start Neovim

```shell
nvim
```

First launch bootstraps lazy.nvim and installs every plugin pinned in
`lazy-lock.json`. This takes a minute. Then:

- `:Lazy restore` — force all plugins to the exact commits in the lockfile
- `:checkhealth` — flags missing external tools (node, ripgrep, C compiler for treesitter)

## Plugin lockfile workflow

`lazy-lock.json` pins exact plugin versions and is tracked in git.

- `:Lazy update` pulls newer commits and rewrites the lockfile → commit the change
- `:Lazy restore` reads the lockfile and pulls plugins back to those commits

Update writes the file, restore reads it. Commit the lockfile after every update
so other machines reproduce the same versions.
