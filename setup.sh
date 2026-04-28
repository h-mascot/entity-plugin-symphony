#!/bin/bash
# Setup script for entity-plugin-symphony
# Copies the entity.ex tracker adapter to your Symphony installation

SYMHONY_PATH="${SYMPHONY_PATH:-~/Code/symphony/elixir}"
DEST="$SYMHONY_PATH/lib/symphony_elixir/tracker/entity.ex"

if [ ! -f "entity.ex" ]; then
  echo "Error: entity.ex not found in current directory"
  exit 1
fi

cp entity.ex "$DEST"
echo "Copied entity.ex to $DEST"

# Check if "entity" is in tracker config
if ! grep -q '"entity"' "$SYMHONY_PATH/lib/symphony_elixir/tracker.ex" 2>/dev/null; then
  echo "Warning: 'entity' tracker kind not found in tracker.ex - you may need to add it"
fi

echo "Setup complete. Restart Symphony to load the adapter."
