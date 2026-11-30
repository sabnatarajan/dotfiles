# OpenCode TUI layout. Inside a multiplexer, keep one OpenCode session per
# pane and let the multiplexer own tabs/agent reporting. Elsewhere, use
# OpenCode's own horizontal session tabs.
set -l opencode_tui '{"session":{"sidebar":"hide"},"tabs":{"mode":"on","layout":"horizontal","scope":"cwd","indicators":"numbers"}}'

if test "$HERDR_ENV" = 1; or test -n "$HC_TERMINAL_ID"; or test -n "$REX_BLOCK"
    set opencode_tui '{"session":{"sidebar":"hide"},"tabs":{"mode":"off"}}'
end

set -gx OPENCODE_CLI_CONFIG_CONTENT $opencode_tui
