#!/bin/sh
set -eu

: "${OPENCODE_SERVER_PASSWORD:?OPENCODE_SERVER_PASSWORD must be set at runtime}"
: "${GIT_HOST:?GIT_HOST must be set at runtime}"
: "${GIT_USERNAME:?GIT_USERNAME must be set at runtime}"
: "${GIT_PASSWORD:?GIT_PASSWORD must be set at runtime}"

mkdir -p /workspace "$XDG_CONFIG_HOME/opencode" "$MISE_DATA_DIR" "$MISE_CONFIG_DIR"
if [ ! -e "$XDG_CONFIG_HOME/opencode/opencode.json" ]; then
  printf '{"shell":"/usr/local/bin/mise-shell","skills":["/usr/local/share/opencode/skills"]}\n' \
    > "$XDG_CONFIG_HOME/opencode/opencode.json"
fi
cd /workspace
git config --global credential.helper /usr/local/bin/git-credential-env
opencode service set password "$OPENCODE_SERVER_PASSWORD"
exec opencode "$@"
