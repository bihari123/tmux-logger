#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source "$CURRENT_DIR/scripts/variables.sh"
source "$CURRENT_DIR/scripts/shared.sh"

main() {
	# Toggle logging: check state first, prompt only when starting
	tmux bind-key "$logging_key" run-shell "$CURRENT_DIR/scripts/toggle_logging.sh"

	# Screen capture: prompt for filename with default
	tmux bind-key "$pane_screen_capture_key" command-prompt \
		-p "Capture filename:" \
		-I "screen-capture-#{session_name}-#{window_index}-#{pane_index}" \
		"run-shell \"$CURRENT_DIR/scripts/screen_capture.sh '%1'\""

	# Save complete history: prompt for filename with default
	tmux bind-key "$save_complete_history_key" command-prompt \
		-p "History filename:" \
		-I "history-#{session_name}-#{window_index}-#{pane_index}" \
		"run-shell \"$CURRENT_DIR/scripts/save_complete_history.sh '%1'\""

	tmux bind-key "$clear_history_key" run-shell "$CURRENT_DIR/scripts/clear_history.sh"
}

main
