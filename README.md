# macOS dotfiles

### Set up dotfiles on a new Mac

- `cd ~/projects && git clone git@github.com:kubk/dotfiles.git`

### Set up scripts

- Make sure you have a `.env` file in your dotfiles directory with your Vercel AI Gateway API key (see `.env.example` for format)
- Run clipboard grammar as `~/projects/dotfiles/clipboard-grammar.sh`
- Make the MCP cleanup scripts globally available:

```sh
ln -s ~/projects/dotfiles/kill-chrome-mcp.sh ~/.local/bin/kill-chrome-mcp.sh
ln -s ~/projects/dotfiles/kill-pg-mcp.sh ~/.local/bin/kill-pg-mcp.sh
ln -s ~/projects/dotfiles/kill-all-mcp.sh ~/.local/bin/kill-all-mcp.sh
```

### Set up npm

- `npm config set ignore-scripts true --global`

### Set up a new symlinks:

- `ln -s ~/projects/dotfiles/.zshrc ~/.zshrc` (it loads `aliases` itself)
- `mv ~/.vimrc ~/projects/dotfiles/.vimrc`
- `ln -s ~/projects/dotfiles/.vimrc ~/.vimrc`
- `mkdir -p ~/.config`
- `ln -s ~/projects/dotfiles/.config/nvim ~/.config/nvim`
- `mkdir -p ~/.config/git`
- `ln -s ~/projects/dotfiles/.config/git/ignore ~/.config/git/ignore`
- `brew install --cask hammerspoon`
- `ln -s ~/projects/dotfiles/.hammerspoon ~/.hammerspoon`
- `mkdir -p ~/.config/cmux`
- `ln -s ~/projects/dotfiles/.config/cmux/cmux.json ~/.config/cmux/cmux.json`
- `ln -s ~/projects/dotfiles/.config/cmux/settings.json ~/.config/cmux/settings.json`
- `mkdir -p ~/Library/Preferences/pnpm`
- `ln -s ~/projects/dotfiles/.config/pnpm/config.yaml ~/Library/Preferences/pnpm/config.yaml`
- `brew install --cask visual-studio-code`
- `mkdir -p ~/Library/Application\ Support/Code/User`
- `ln -sf ~/projects/dotfiles/.config/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json`
- `ln -s ~/projects/dotfiles/com.egor.disable-dnd-key.plist ~/Library/LaunchAgents/` (makes the F6 moon key a plain F6 so it can't turn on Do Not Disturb)

### Hammerspoon

- Enable Hammerspoon in **System Settings → Privacy & Security → Accessibility**
- Enable **Launch Hammerspoon at login** in Hammerspoon settings
- In Apple Mail, `Cmd+V` pastes text without source formatting while images and files use normal paste
- A tool to fix typos / proofread: http://flocrivello.com/smooth-brain/

### Neovim

Install these before using the Neovim config:

- `@vtsls/language-server` installed globally with npm
- `lazy.nvim` at `~/.local/share/nvim/lazy/lazy.nvim`

`lazy-lock.json` pins and installs the editor plugins, but it cannot install
Neovim, command-line tools, the TypeScript language server, or `lazy.nvim`
itself.

- `Space e` → reveal the current file in the tree; from inside the tree, close it
- `Ctrl+h` → move to the file tree / left window
- `Ctrl+l` → move to the editor / right window
- `Space p` → fuzzy-search all project files (`.gitignore` is respected)
- `Space f g` → search project file contents
- `gd` or `Ctrl+]` → go to the definition and center it on screen
- `grr` → show all usages in the quickfix window
- `Ctrl+o` → jump back
- `Ctrl+i` → jump forward
- In visual mode, `Cmd+C` → copy the selection to the macOS clipboard
- In insert mode, `Tab` → select/accept an autocomplete suggestion
- In insert mode, `Shift+Tab` → move backward through snippet placeholders
- In insert mode, `Ctrl+Space` → manually open autocomplete or documentation

### Codex and Claude skills

- Store custom Codex skills in `~/projects/dotfiles/.codex/skills/<skill-name>`
- Sync them with `~/projects/dotfiles/.codex/link-skills.sh`
- This links custom skills into `~/.codex/skills` (without replacing Codex's built-in `.system` skills) and `~/.claude/skills`
- In Claude Code, call a skill by its full name, e.g. `/cmux-browser`
- Current custom skills in this repo: `agent-desktop`, `agent-desktop-macos`, `cmux-browser`, `cloudflare-d1`, `clean-up-mac-storage`, `commit`, `commit-push`, `commit-yours`, `computer-use`, and `exhaustive-checks`

### Cmux

Set up:
- Press `Cmd+Shift+P`, search for **Show Listening Ports in Sidebar**, and toggle it off

Shortcuts:
- `Cmd+D` → open a new pane on the right
- `Cmd+T` → open a new surface/tab inside the current pane
- `Cmd+B` → toggle the sidebar
- `Cmd+Shift+[` / `Cmd+Shift+]` → switch to the previous/next surface
- `Cmd+Shift+U` → jump to the latest unread notification

### Rex

Set up:
- `mkdir -p ~/.config/rex`
- `ln -s ~/projects/dotfiles/.config/rex/init.lua ~/.config/rex/init.lua`
- After editing `init.lua`, run `rex config reload`

Shortcuts:
- `Cmd+N` → new session starting in `~/projects`
- `Cmd+Shift+R` → rename the current session

Font size:
- Set the default terminal font size (`Cmd +` only resizes the current block): quit Rex with `Cmd+Q`, run the command below from another terminal, then reopen Rex

```sh
defaults write com.superlogical.rex Workspace.terminalFontPointSize -float 15
```

### External monitor brightness

- `brew install m1ddc`
- `m1ddc set luminance 40` → set brightness (0–100); the monitor keeps it after a power cycle

### Spotlight

- Exclude `~/projects` from indexing in **System Settings → Spotlight → Search Privacy**

### Set up Vimium

- Hit `?` in Vim mode > Option > Custom key mappings > Insert the `vimium` file

### Git
- `git config --global core.editor "vim"`
- `git config --global push.autoSetupRemote true`

### Raycast app hotkeys

- Disable/override default macOS shortcut
  - `System Settings > Keyboard > Keyboard Shortcuts > Window > Minimize` → re-assign `Cmd+M` to an impossible shortcut
- Main app shortcuts
  - `Cmd+G` → Google Chrome
  - `Cmd+E` → Telegram
  - `Cmd+J` → Slack
  - `Cmd+M` → Cmux
  - `Cmd+I` → Notes
  - `Cmd+O` → Amp
  - `Cmd+Space` → Task Cracker
- To set this in Raycast
  - Open settings with `Cmd+,`
  - Go to **Extensions**
  - Find the app extension and set the desired key in **Hotkey**
