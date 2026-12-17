#!/usr/bin/env bash

show_status() {
	local storage="${DOTLY_HOME:-$HOME/.dotly}"
	local entry code label
	local errors=0

	printf '%s storage status\nLocation: %s\n\n' "$APP_NAME" "$storage"
	for entry in files backups config; do
		code="$STATUS_OK"
		if [[ "$entry" == config ]]; then
			check_file_existence "$storage/$entry" || code=$?
		else
			check_directory_existence "$storage/$entry" || code=$?
			entry="$entry/"
		fi

		case "$code" in
			"$STATUS_OK")      label=OK ;;
			"$STATUS_MISSING") label=MISSING ;;
			*)                 label=INVALID ;;
		esac
		printf '%-10s %s\n' "[$label]" "$entry"
		if [[ "$code" != "$STATUS_OK" ]]; then
			(( ++errors ))
		fi
	done

	if (( errors > 0 )); then
		printf '\nStorage is incomplete.\n'
		return 1
	fi
	printf '\nStorage is healthy.\n'
}
