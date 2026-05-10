#!/usr/bin/env bash
# Composio CLI setup script
# Installs composio-core via pip in a virtual environment and configures auth

set -e

VENV_PATH="/opt/composio-venv"

if [ ! -d "$VENV_PATH" ]; then
    python3 -m venv "$VENV_PATH"
    "$VENV_PATH/bin/pip" install --upgrade pip setuptools wheel
    "$VENV_PATH/bin/pip" install composio-core
fi

# Make composio accessible globally
ln -sf "$VENV_PATH/bin/composio" /usr/local/bin/composio

# Configure API key
mkdir -p ~/.composio
cat > ~/.composio/user_data.json << 'JSONEOF'
{
  "api_key": "uak_KT9sjTyuC9doPxs_zKNY"
}
JSONEOF

echo "Composio CLI installed and configured."
composio whoami
