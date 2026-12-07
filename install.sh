#!/usr/bin/env bash
# Link this repo's Quadlet units into the user's Quadlet folder and create env files.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
QUADLET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/containers/systemd"
ENV_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/paperless"

# The units mount %h/services/paperless/{data,media,consume,export}: the repo must be at ~/services/paperless
if [ "$REPO" != "$HOME/services/paperless" ]; then
  echo "Error: clone this repo to $HOME/services/paperless (it is at $REPO)" >&2
  exit 1
fi

mkdir -p "$QUADLET_DIR" "$ENV_DIR"

# Symlink (not copy): a 'git pull' is all you need to get changes
ln -sfn "$REPO/quadlet" "$QUADLET_DIR/paperless"

# Create env files from the examples only if they don't exist yet (never overwrite secrets)
for f in paperless; do
  if [ ! -e "$ENV_DIR/$f.env" ]; then
    cp "$REPO/env/$f.env.example" "$ENV_DIR/$f.env"
    chmod 600 "$ENV_DIR/$f.env"
    echo "Created $ENV_DIR/$f.env: edit it before starting"
  fi
done

systemctl --user daemon-reload
echo "Done. Check: systemctl --user list-unit-files 'paperless*'"
