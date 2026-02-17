# dotfiles

Personal environment bootstrap for [Ona](https://ona.com) cloud dev environments.

## What's included

| File | Purpose |
|------|---------|
| `install.sh` | Bootstrap script — Ona runs this automatically |
| `.vimrc` | Vim config (relative line numbers, smart search, splits, keymaps) |
| `.bashrc` | Shell config (vi mode, aliases for git/terraform/python, prompt) |

## Tools installed

- **vim** — editor, shell vi-mode
- **python3** + pip + venv
- **terraform** 1.7.5
- **curl**, **jq**, **tree**

## Setup

1. Point Ona at this repo: **Settings > Preferences** → paste repo URL
2. Every new environment auto-runs `install.sh`

## Updating

Changes apply to **new environments only**. To update a running environment:

```bash
cd ~/dotfiles && git pull && ./install.sh
```
