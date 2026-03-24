#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source "$CURRENT_DIR/variables.sh"
source "$CURRENT_DIR/shared.sh"

main() {
	if supported_tmux_version_ok; then
		local name="$1"
		local file="${screen_capture_path}/${name}.log"
		mkdir -p "${screen_capture_path}"
		tmux capture-pane -J -p > "${file}"
		remove_empty_lines_from_end_of_file "${file}"
		display_message "Screen capture saved to ${file}"
	fi
}
main "$1"
