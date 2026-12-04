---
name: clean-up-mac-storage
description: Find what fills this Mac's disk, show it, and move what the user picks to the Trash. Only when the user calls it by name.
disable-model-invocation: true
---

# Clean up Mac storage

## 1. Scan everything, hidden folders included

Earlier cleanups missed things like `tode` (2 GB in `~/.local/share`, `~/.local/lib` and `~/.local/bin`) because they only checked well-known cache paths. Start from the top and drill down, never from a list of guesses:

```sh
df -h /System/Volumes/Data
du -sk ~/.[!.]* ~/* 2>/dev/null | sort -rn | head -30
du -sk ~/Library/* ~/Library/Caches/* ~/Library/Application\ Support/* 2>/dev/null | sort -rn | head -40
du -sk ~/.local/share/* ~/.local/lib/* ~/.cache/* 2>/dev/null | sort -rn | head -20
find ~/projects -maxdepth 3 -type d -name node_modules -prune -exec du -sk {} + | sort -rn
```

Go one level deeper into anything over about 500 MB until each entry is a single tool or app. For an unknown folder, find what it is from its binary in `~/.local/bin`, `package.json`, `VERSION`, or the app bundle ID, and say when it was last used (newest mtime).

Usual large items on this Mac: pnpm store (`~/Library/pnpm/store`), project `node_modules`, `~/.npm`, Claude Code versions (`~/.local/share/claude/versions`), Codex caches (`~/.cache/codex-runtimes`, `~/Library/Caches/com.openai.codex`), Colima VM (`~/.colima`), macOS aerial wallpapers (`~/Library/Application Support/com.apple.wallpaper/aerials`), app updater caches in `~/Library/Caches`, Playwright/Puppeteer browsers, Go, Homebrew, Hugging Face, Downloads.

Mail, Messages, Chrome profile and `~/.Trash` need Full Disk Access; say they were skipped.

## 2. Show it

List every group biggest first: size, item count, last changed, and one label:
- Safe to remove: caches and downloads that come back on their own
- Review first: personal files, app data, agent history
- Clean up elsewhere: has its own command (`pnpm store prune`, `go clean -cache -modcache`, `brew cleanup --prune=all`, `npm cache clean --force`, `uv cache clean`, `docker system prune -af`)

Prefer an artifact page with a checkbox per row and a "Copy commands" bar, if the artifact tools are available; otherwise a table. Let the user pick.

## 3. Remove only what was picked

- Use `trash` (built into macOS), never `rm -rf`.
- Claude Code: keep the version `~/.local/bin/claude` points to.
- For app data, trash caches only (`Cache`, `CachedData`, `CachedExtensionVSIXs`, `Crashpad`, `*.ShipIt`), not settings, unless the user asks to remove the whole app.
- Removing a whole app: also find its bundle ID files in `~/Library/{Caches,Preferences,HTTPStorages,Saved Application State,Logs}`.
- Downloads, Music, Documents: open the folder, don't trash it.
- Report free space before and after. Space returns only after emptying the Trash; ask before emptying it, since it may hold other things.
