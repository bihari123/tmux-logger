#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source "$CURRENT_DIR/variables.sh"
source "$CURRENT_DIR/shared.sh"

pane_unique_id() {
	tmux display-message -p "#{session_name}_#{window_index}_#{pane_index}"
}

set_logging_variable() {
	local value="$1"
	local pane_unique_id="$(pane_unique_id)"
	tmux set-option -gq "@${pane_unique_id}" "$value"
}

is_logging() {
	local pane_unique_id="$(pane_unique_id)"
	local current_pane_logging="$(get_tmux_option "@${pane_unique_id}" "not logging")"
	[ "$current_pane_logging" == "logging" ]
}

stop_logging() {
	set_logging_variable "not logging"
	tmux pipe-pane
	display_message "Logging stopped"
}

start_logging() {
	local name="$1"
	local file="${logging_path}/${name}.log"
	mkdir -p "${logging_path}"
	set_logging_variable "logging"
	"$CURRENT_DIR/start_logging.sh" "${file}"
	display_message "Started logging to ${file}"
}

main() {
	if ! supported_tmux_version_ok; then
		return
	fi

	if is_logging; then
		stop_logging
	else
		tmux command-prompt \
			-p "Log filename:" \
			-I "#{session_name}-#{window_index}-#{pane_index}" \
			"run-shell \"$CURRENT_DIR/start_logging_with_name.sh '%1'\""
	fi
}
main
