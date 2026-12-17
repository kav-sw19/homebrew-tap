# kav-sw19/homebrew-tap

Homebrew formulae and casks for:

- [**whosup**](https://github.com/kav-sw19/whosup): a live terminal view of your coding-agent sessions (pi, Claude Code, Codex, opencode, Gemini CLI, aider), their sub-agents and open terminals.
- [**Dōkutsu**](https://github.com/kav-sw19/dokutsu) (formerly Isola): a free, open-source notch app for macOS, with music, meetings, files, timers and more.

```sh
brew tap kav-sw19/tap
brew trust kav-sw19/tap   # Homebrew 7 asks before loading formulae and casks from other taps
brew install kav-sw19/tap/whosup
brew install --cask kav-sw19/tap/dokutsu
```

Installing by the full name trusts only that formula or cask, not the rest of this tap.

whosup's formula is updated by its release workflow; Dōkutsu's cask by its `scripts/release.sh`. Dōkutsu updates itself with Sparkle, so `brew upgrade` isn't needed for it. Dōkutsu is self-signed and not notarised by Apple: if macOS can't verify it, open it once, then choose **System Settings → Privacy & Security → Open Anyway**.
