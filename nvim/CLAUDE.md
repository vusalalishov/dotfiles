# Neovim Config

Personal Neovim setup. Plugin manager: **lazy.nvim**. Colorscheme: **everforest** (hard dark). Leader: `<Space>`.

## Load order (`init.lua`)
1. `config.lazy` — bootstraps lazy.nvim, sets leader, imports all of `lua/plugins/`
2. `config.statusline`
3. `config.common`
4. `config.keymap`
5. `config.format` — format-on-save
6. sources `config.vim` (legacy vimscript settings) last

> Note: `init.lua` sources `~/.config/nvim/config.vim`, so this dir is expected to be symlinked/installed to `~/.config/nvim`.

## Layout
```
init.lua              entry point, requires config.* then sources config.vim
config.vim            legacy vimscript: options, clipboard maps, per-filetype indent
lua/config/
  lazy.lua            lazy.nvim bootstrap + setup (imports "plugins")
  common.lua          extra vim.o options (signcolumn, search)
  keymap.lua          global keymaps (Esc clears search, C-s save-all, S-u redo)
  format.lua          format-on-save: filetype -> shell filter command table
  statusline.lua      custom statusline w/ _G.git_branch() helper
lua/plugins/          one file per plugin, each returns a lazy.nvim spec
  cmp.lua             nvim-cmp (completion) + cmp-nvim-lsp
  colorscheme.lua     sainnhe/everforest
  file_explorer.lua   nvim-tree (floating, 80% width) — disables netrw
  fzf.lua             ibhagwan/fzf-lua (files/grep/buffers)
  git.lua             tpope/vim-fugitive
  lsp.lua             neovim/nvim-lspconfig + per-server setup
  avante.lua          yetone/avante.nvim — AI agent panel via ACP → claude CLI
lazy-lock.json        pinned plugin versions
lazy/                 vendored plugin sources (lazy.nvim deps — do NOT edit)
```

## Keymaps (leader = Space)
| Key | Action | Source |
|-----|--------|--------|
| `<Esc>` | clear search highlight | keymap.lua |
| `<C-s>` | save all (`:wa`) | keymap.lua |
| `<S-u>` | redo | keymap.lua |
| `<leader>cp` | copy file path relative to project root (`*` register) | keymap.lua |
| `<leader>y/d/p/P` | clipboard yank/del/paste (`*` register) | config.vim |
| `<C-j>/<C-k>` | jump 10 lines down/up | config.vim |
| `<C-x>` | toggle nvim-tree on current file | config.vim |
| `ff` | FzfLua git_files | fzf.lua |
| `<C-g>` | FzfLua live_grep | fzf.lua |
| `<C-b>` | FzfLua buffers | fzf.lua |
| `<leader>g` | `:Git` (fugitive, bottom split) | git.lua |
| `<leader>a` | toggle Avante agent panel (`:AvanteToggle`) | avante.lua |
| `gd` `gi` `gr` `K` `<C-r>` `<C-d>` `<leader>e` | LSP: def / impl / refs / hover / rename / doc-symbols / diagnostics | lsp.lua |

Inside fzf preview: `<C-j>/<C-k>` scroll preview.

## LSP servers (lsp.lua)
Enabled: `pyrefly`, `typos_lsp`, `ts_ls`, `gopls`, `nixd`, `terraformls`, `dartls`.
`pyright` is configured but commented out (pyrefly used instead).
Server binaries are NOT installed here — provided externally (devbox/nix in the parent dotfiles repo). No mason.
Completion capabilities flow from cmp via `vim.g.cmp_capabilities`.

## AI agent (avante.lua)
- Provider is **claude-code over ACP** — Avante talks to the local `claude` CLI, not the Anthropic API.
- Requires the `claude-code-acp` binary on PATH: `npm i -g @zed-industries/claude-code-acp`.
  (NOT `acp-claude-code` from avante's README — it's unmaintained and broken against current `@anthropic-ai/claude-code`, which is now a CLI-only wrapper with no importable SDK.)
- npm's global prefix here is the *relative* `prefix=tools/npm/node_modules` in `~/.npmrc`, so global installs are cwd-dependent. Install from `$HOME` or pass `--prefix "$HOME/tools/npm/node_modules"`; the on-PATH bin dir is `~/tools/npm/node_modules/bin`.
- Auth comes from the logged-in `claude` CLI (`claude /login`); no API key needed.
- `<leader>a` directly maps `:AvanteToggle`, so it shadows Avante's default `<leader>a*` sub-mappings (aa/at/an/ae) — use `:Avante*` commands for those.

## Format-on-save (format.lua)
- Edit the `formatters` table at the top: `["<filetype>"] = "<shell command>"`.
- The command is a **stdin->stdout filter**: it receives the buffer on stdin and must print formatted output to stdout. `{file}` expands to the buffer's path (for parser-detecting tools like prettier).
- Runs on `BufWritePre`; rewrites the buffer in place before the write (cursor/view preserved).
- Missing binary -> warned once, skipped. Non-zero exit or empty output -> buffer left untouched, error shown. So it never destroys a file on formatter failure.
- Filetype-keyed (so terraform key is `terraform`, not `tf`). Note: `dart format` has no stdin mode, so it isn't seeded here.

## Conventions
- Lua indent: 4 spaces. Per-filetype indent set in `config.vim` (go/lua/c = 4, ts/js/json/dart/tf = 2).
- New plugin = new file in `lua/plugins/` returning a lazy spec; it's auto-imported.
- `checker.enabled = false` — plugins are NOT auto-updated; versions pinned in lazy-lock.json.

## Don't
- Don't edit anything under `lazy/` (vendored plugin code).
