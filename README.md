# pyx Docs Mirror

Local mirror of [docs.pyx.dev](https://docs.pyx.dev) for offline access and LLM context.

## Files

- `pyx-docs-full.txt` - Complete documentation in one file (optimized for LLM consumption)
- `pages/` - Individual HTML pages for each doc section
- `sync_docs.sh` - Script to sync from docs.pyx.dev

## Usage

### Read the docs
```bash
cat pyx-docs-full.txt
```

### Manual sync
```bash
./sync_docs.sh
```

### Auto-sync (macOS)

Copy the launchd plist to run twice daily:
```bash
cp com.astral.pyx-docs-sync.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.astral.pyx-docs-sync.plist
```

## For Claude/LLM Context

The `pyx-docs-full.txt` file contains the complete pyx documentation in a format optimized for LLMs. Use it as context when answering questions about pyx features, configuration, pricing, or integrations.
