#!/bin/bash
# Sync pyx docs from docs.pyx.dev
# Run periodically via launchd to keep docs up to date

DOCS_DIR="$HOME/Desktop/pyx/docs-mirror"
LOG_FILE="$DOCS_DIR/sync.log"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

cd "$DOCS_DIR" || exit 1

# Download main full-text docs
TEMP_FILE=$(mktemp)
if curl -sS https://docs.pyx.dev/llms-full.txt -o "$TEMP_FILE"; then
    # Check if content changed
    if ! cmp -s "$TEMP_FILE" "pyx-docs-full.txt" 2>/dev/null; then
        mv "$TEMP_FILE" "pyx-docs-full.txt"
        log "Updated pyx-docs-full.txt"
        echo "Docs updated at $(date)"
    else
        rm "$TEMP_FILE"
        log "No changes to docs"
    fi
else
    rm -f "$TEMP_FILE"
    log "ERROR: Failed to download docs"
    exit 1
fi

# Download individual pages for detailed reference
PAGES=(
    "authentication"
    "concepts"
    "contact"
    "gpu"
    "installation"
    "installing"
    "managing-packages"
    "mirroring"
    "permissions"
    "pricing"
    "publishing"
    "static-ips"
    "usage"
    "views"
)

mkdir -p pages

for page in "${PAGES[@]}"; do
    TEMP_FILE=$(mktemp)
    # Try to get the markdown version if available, otherwise HTML
    if curl -sS "https://docs.pyx.dev/${page}" -o "$TEMP_FILE" 2>/dev/null; then
        if [ -s "$TEMP_FILE" ]; then
            if ! cmp -s "$TEMP_FILE" "pages/${page}.html" 2>/dev/null; then
                mv "$TEMP_FILE" "pages/${page}.html"
                log "Updated pages/${page}.html"
            else
                rm "$TEMP_FILE"
            fi
        else
            rm "$TEMP_FILE"
        fi
    else
        rm -f "$TEMP_FILE"
    fi
done

log "Sync complete"
