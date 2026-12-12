# Neovim Config — A Development Environment Brought to Life by Heroines

🇯🇵 [日本語](./README.md) | 🇺🇸 English

![header](./assets/header.png)

## Features

- **Colorscheme**: A calm palette based on [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim)
- **Plugin management**: Automatic setup of plugins, LSP servers, and formatters with [lazy.nvim](https://github.com/folke/lazy.nvim) and [Mason](https://github.com/williamboman/mason.nvim)
- **Language support**: LSP and formatting for Lua, Python, C, web languages, Bash, LaTeX, PHP, SQL, QML, and more
- **Writing and research**: LaTeX, Jupyter execution, and comfortable Japanese SKK input with [VimTeX](https://github.com/lervag/vimtex), [Molten](https://github.com/benlubas/molten-nvim), and [skkeleton](https://github.com/vim-skk/skkeleton)
- **Custom snippets**: Input helpers for LaTeX and BibTeX
- **Fast search and navigation**: Find files and jump through text with [Telescope](https://github.com/nvim-telescope/telescope.nvim) and [Flash](https://github.com/folke/flash.nvim)
- **Character touches**: Anime characters add personality to development with the startup dashboard, notifications for editing actions, and status-line messages based on save state

## Requirements

- **OS**: Arch Linux (including WSL)
- **Package manager**: `pacman`

## Directory Structure

```
nvim/
    ├ init.lua              # Entry point
    ├ lazy-lock.json        # Plugin lockfile
    ├ .clang-format         # Formatter for C-family languages (C, C++, Objective-*)
    ├ lua/
    │   ├ core/             # Options, keymaps, and autocmds
    │   ├ plugins/          # Plugin configurations (lazy.nvim)
    │   ├ data/             # Notification message data
    │   └ snippets/         # Custom snippets
    └ assets/               # README images
```

## Installation

### 1. Prerequisites and clone

```bash
sudo pacman -S --needed git curl unzip sudo
git clone https://github.com/Samemaru07/nvim-config ~/.config/nvim
```

### 2. Install dependencies

Install the packages and auxiliary files required for Neovim, Treesitter, LaTeX, Jupyter, and SKK. On WSL, `win32yank.exe` is also extracted automatically.

```bash
~/.config/nvim/install.sh
```

If you use GitHub integration, authenticate with:

```bash
gh auth login
```

### 3. First launch

```bash
nvim
```

On first launch, `lazy.nvim` and `Mason` automatically set up plugins and LSP servers.

## Keymaps

- Both `<leader>` and `<localleader>` are mapped to Space.
- Registers (`"`) are shared with the system clipboard.
- For other keymaps, press `<leader>` to see the `which-key` guide.

| Key                | Mode                 | Action                                                   |
| :----------------- | :------------------- | :------------------------------------------------------- |
| `<C-s>`            | n, i, v              | Format and save                                          |
| `<leader>sq`       | n, v                 | Format, save, and delete the buffer                      |
| `<C-g>`            | i, v, c, t           | Escape (switch to terminal normal mode in a terminal)    |
| `dd`               | n                    | Delete line to the black-hole register                           |
| `c`                | n, v                 | Change to the black-hole register (preserve clipboard)           |
| `xx` / `<leader>x` | n                    | Cut line to the clipboard                                |
| `p`                | v                    | Paste without overwriting the register                   |
| `s`                | n, v, o              | Jump to a label with Flash                               |
| `<C-\>`            | i, n, t              | Toggle terminal                                          |
| `<leader>ff`       | n                    | Find files (Telescope)                                   |
| `<leader>fg`       | n                    | Search all text / grep (Telescope)                       |
| `<leader>o`        | n                    | Open Oil (floating window)                               |
| `<leader>g`        | n                    | Launch LazyGit                                           |
| `<localleader>ll`  | n                    | Start / stop LaTeX compilation (VimTeX)                  |
| `<localleader>mc`  | n                    | Execute the current Notebook cell (Molten)               |
| `<C-j>`            | i, c                 | Toggle Japanese SKK input                                |
| `;`                | i (SKK hiragana mode) | Sticky Shift (skkeleton)                                 |

## Special Touches

### SKK Mode Display

The current SKK input mode is displayed in the status line.

![demo-skk](./assets/nvim-skk.gif)

_Note: This is a demonstration captured with the old UI. It works the same way in the current setup._

| Mode                 | Display |
| -------------------- | ------- |
| English input        | [A]     |
| Hiragana input       | [あ]    |
| Katakana input       | [ア]    |
| Half-width Katakana  | [ｱ]     |

### Dashboard

Every time Neovim starts, ASCII art and a quote from **Mion Sonozaki** of "Higurashi When They Cry" welcome you.

![dashboard](./assets/dashboard.png)

> She's my first love. I would love to have her as my wife.

<details>
<summary>How to Create Braille ASCII Art</summary>

The art was created with the [Braille ASCII Art Generator](https://lazesoftware.com/ja/tool/brailleaagen/).

1. Prepare an image to convert to Braille ASCII art.
    - The blush on the cheeks may not be recognized, so paint it dark gray and add white highlights.
    - Fine shadows can look distracting in ASCII art, so use consistent colors for areas such as the hair.
    - Paint the background white so it does not obscure Mion when converted.
2. Open the site, select `画像から` (From Image), and set `拡大縮小` (Scale) to around 30%.
    - Open `詳細設定` (Advanced Settings), check `ネガポジ反転する` (Invert), and click `実行` (Run).
    - Adjust the font size to match your environment. A black background can make the result easier to see; the result text block can also be resized.
3. Click `クリップボードにコピー` (Copy to Clipboard) and assign the result to `header_art` in `lua/plugins/alpha.lua`.
    - Trim some lines from the top and bottom so the quote remains visible.

![dashboard-making](./assets/dashboard-making-figure.png)

> Mion's image is from [this post](https://x.com/5sVzDwTrW9kzYjs/status/1810690455992205717).

</details>

### Notification Messages

Random messages from anime characters appear in response to copy, paste, cut, and delete actions. Featured series include "Code Geass", "Fafner in the Azure", "Rascal Does Not Dream of Bunny Girl Senpai", "Kantai Collection", "Chainsaw Man", and "Ghost in the Shell: S.A.C.".
You can edit the messages in `lua/data/messages.lua`.

#### Favorite Messages

![nvim-notify](./assets/nvim-notify.png)

_Note: This image was captured with the old UI. The notification behavior and messages are unchanged._

| Action | Character                  | Message                                                                                                                      |
| ------ | -------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| Copy   | Maya (Fafner in the Azure) | I'll help!<br>I helped copy 3 lines too. ...Doing things together is kinda fun, isn't it?                                    |
| Paste  | Fubuki (Kantai Collection) | Sorry to keep you waiting!<br>Pasted 3 lines! Ehehe, ...did I do a good job? I think I'm getting a bit more confident!       |
| Cut    | Power (Chainsaw Man)       | Now, continue!<br>I ripped out 3 lines! Hahahaha! Anything vanishes in my hands! ...So, what're you gonna do with this?      |
| Delete | Tachikoma (GitS: S.A.C.)   | I cut it out!<br>I cut out 3 lines! I'll bring them over here for now. ...Huh? Where was I supposed to carry them again?     |

> Precious. Absolutely precious.

### Status Line

A message inspired by famous Gundam quotes is displayed according to whether the file has been saved. Edit these messages in `lua/plugins/lualine.lua`.

![lualine](./assets/lualine.png)

| State   | Character                            | Message                      |
| ------- | ------------------------------------ | ---------------------------- |
| Saved   | Char Aznable (Mobile Suit Gundam)    | Saving is no big deal!       |
| Unsaved | Kamille Bidan (Mobile Suit Z Gundam) | I'll save a file like that!! |

> References:<br>
> "It's no big deal if it doesn't hit!" (Char Aznable / Mobile Suit Gundam, Episode 2: "Destroy Gundam")<br>
> "I'll correct an adult like that!" (Kamille Bidan / Mobile Suit Z Gundam, Episode 13: "The Shuttle Launch")

> This is all I could come up with, but I'm very satisfied.

### Hyper Integration

While editing Markdown, run `:MarkdownPreview` to copy the local server URL to the clipboard. Tachikoma will let you know when it's ready!

Combine this with my [Hyper fork with built-in Webview](https://github.com/Samemaru07/hyper-webview-fork/tree/main) to split a pane and open the URL there for a live preview—no need to arrange a separate browser window.

![hyper-webview](./assets/hyper-webview.png)

## License

[MIT License](./LICENSE)
