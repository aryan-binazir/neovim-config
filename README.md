# neovim-config
The latest (refactored) version of my Neovim configuration. 

Copy `local.lua.example` to `local.lua` and edit it per machine.

## Prerequisites

- `git`, `curl`, `unzip`, `make` and a C compiler: plugin install and builds
- `tree-sitter` CLI 0.26.1 or newer: parsers are not installed without it
- `node`/`npm` and `go`: Mason installs the language servers with them
- `gofmt`, `rustfmt`, and `rust-analyzer` from rustup: these are not Mason-managed
- `rg`: file search and grep
- Optional: `lazygit`, `herdr`

## Agents

Agent integration comes from [herdr-nvim](https://github.com/ChmaraX/herdr-nvim). The keys below need the `herdr` CLI and a running herdr server. They reach that server's agents from any Neovim, including one started outside a herdr session.

- `Space cc`: comment on the line or selection for the agent
- `Space cl`: list agent comments
- `Space cs`: paste comments to the agent
- `Space cS`: submit comments to the agent
- `Space ci`: reference the line or selection at the agent's cursor

Via ssh:
```
git clone git@github.com:aryan-binazir/neovim-config.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```

Via http:
```
git clone https://github.com/aryan-binazir/neovim-config.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```
