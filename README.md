# nvim-webdev (Enhanced + Avante AI)

A Neovim config tuned for web development with Copilot-like AI chat via avante.nvim + Gemini.

## Requirements

- Neovim >= 0.9
- `git`, `node`, `npm`
- `zig` or `gcc` (for treesitter compilation)
- `make` (for avante.nvim build)
- Optional: `prettier`, `dart`, `php-cs-fixer`, `stylua`, `eslint_d`

## Installation

```bash
# 1. Backup existing config
mv ~/.config/nvim ~/.config/nvim.bak

# 2. Copy this config (rename folder to nvim)
cp -r nvim-avante ~/.config/nvim

# 3. Open nvim and install plugins
nvim +PackerSync

# 4. Install LSP servers (run inside nvim after PackerSync)
:MasonInstall ts_ls cssls html jsonls eslint emmet_ls intelephense dartls pyright lua_ls
```

## Gemini API Key Setup (Free)

1. Go to https://aistudio.google.com/app/apikey
2. Click **"Create API Key"** — it's free
3. Add it to your shell config:

```bash
# Add to ~/.bashrc or ~/.zshrc
export GEMINI_API_KEY="your_api_key_here"

# Reload
source ~/.bashrc   # or source ~/.zshrc
```

4. Open Neovim — avante will pick it up automatically.

---

## Keymaps Cheatsheet

### AI Chat (avante.nvim)
| Key | Action |
|-----|--------|
| `<leader>aa` | Open AI chat panel |
| `<leader>ae` | Edit selected code with AI (visual mode) |
| `<leader>ar` | Refresh chat |
| `<leader>af` | Focus chat panel |
| `<leader>aS` | Stop generation |
| `<C-s>` (in chat) | Send message |
| `co` | Accept our version of diff |
| `ct` | Accept AI's version of diff |
| `cb` | Accept both versions |

### General
| Key | Action |
|-----|--------|
| `<leader>` | `\` (backslash) |
| `jj` | Exit insert mode |
| `<leader>f` | Toggle file tree |
| `<leader>F` | Reveal current file in tree |
| `<leader>y` | Yank to system clipboard |
| `<leader>s` | Search & replace word under cursor |

### LSP
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Go to references |
| `K` | Hover docs |
| `<leader>rn` | Rename symbol |
| `<F3>` | Format buffer |
| `<F4>` | Code action |
| `[d` / `]d` | Prev/next diagnostic |
| `<leader>d` | Show diagnostic float |

### Telescope
| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<C-p>` | Git files |
| `<leader>fg` | Live grep |
| `<leader>gg` | Grep word |
| `<leader>fb` | Find buffers |
| `<leader>fr` | Recent files |
| `<leader>fd` | Diagnostics |

### Buffers / Splits
| Key | Action |
|-----|--------|
| `<Tab>` | Next buffer |
| `<S-Tab>` | Prev buffer |
| `<leader>x` | Close buffer |
| `<C-h/j/k/l>` | Move between splits |

### Git (Gitsigns)
| Key | Action |
|-----|--------|
| `]c` / `[c` | Next/prev hunk |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame line |
| `<leader>gs` | Stage hunk |
| `<leader>gr` | Reset hunk |

### Harpoon
| Key | Action |
|-----|--------|
| `<leader>h` | Mark file |
| `<leader>e` | Harpoon menu |

### Trouble
| Key | Action |
|-----|--------|
| `<leader>tt` | Toggle diagnostics panel |
| `<leader>tw` | Workspace diagnostics |

### Comments
| Key | Action |
|-----|--------|
| `gcc` | Toggle line comment |
| `gc` (visual) | Toggle comment block |
