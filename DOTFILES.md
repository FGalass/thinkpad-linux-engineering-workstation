# Dotfiles

**Status: configuration export pending.** No raw files from the workstation have been collected yet. This is deliberate: a plausible example is not the same as a working configuration.

Planned structure:

```text
dotfiles/
├── niri/    # Reviewed workspace, keybinding and window-rule fragments
└── foot/    # Reviewed terminal appearance/settings
```

Collection procedure:

1. Inspect the active Niri and foot configuration locally.
2. Copy only relevant sections into a separate staging directory; do not bulk-copy the home directory.
3. Remove absolute personal paths, user-specific IDs, commands containing tokens, private endpoints and any unrelated settings.
4. Review the staged files and verify configuration syntax on the intended software version.
5. Label each fragment as verified export or untested example, with capture date.
6. Commit only the reviewed text. No wallpaper or third-party proprietary asset is included.

The baseline workspace names and confirmed application list are in [workflow.md](WORKFLOW.md).
