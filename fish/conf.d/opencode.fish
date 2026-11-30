# OpenCode TUI layout, applied as an authoritative inline override so the
# running TUI cannot replace it by rewriting cli.json.
set -gx OPENCODE_CLI_CONFIG_CONTENT '{"session":{"sidebar":"hide"},"tabs":{"mode":"on","layout":"horizontal","scope":"cwd","indicators":"numbers"}}'
