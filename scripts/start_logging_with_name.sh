#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source "$CURRENT_DIR/variables.sh"
source "$CURRENT_DIR/shared.sh"

pane_unique_id() {
	tmux display-message -p "#{session_name}_#{window_index}_#{pane_index}"
}

main() {
	local name="$1"
	local file="${logging_path}/${name}.log"
	mkdir -p "${logging_path}"
	local pane_unique_id="$(pane_unique_id)"
	tmux set-option -gq "@${pane_unique_id}" "logging"
	"$CURRENT_DIR/start_logging.sh" "${file}"
	display_message "Started logging to ${file}"
}
main "$1"
