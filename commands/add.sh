#!/usr/bin/env bash

add() {
	if (( $# != 1 )); then
		echo "Error: expected 1 argument" >&2
		return 1
	fi

	local path="$1"
	local storage="${DOTLY_HOME:-$HOME/.dotly}"
	if [[ -L "$path" || ! -f "$path" ]]; then
		echo "Error: expected a regular file, not a symlink: $path" >&2
		return 1
	fi

	[[ "$path" == /* ]] || path="$PWD/$path"
	[[ "$storage" == /* ]] || storage="$PWD/$storage"
	local filename="${path##*/}"
	local destination="$storage/files/$filename"
	local backup="$storage/backups/$filename"

	if [[ ! -d "$storage/files" || ! -d "$storage/backups" ]]; then
		echo "Error: run dotly init first" >&2
		return 1
	fi
	if [[ -e "$destination" || -L "$destination" ]]; then
		echo "Error: destination already occupied: $destination" >&2
		return 1
	fi

	create_backup "$path" "$backup" || return 1
	install_link "$path" "$destination" || return "$?"

	printf 'Source: %s\nDestination: %s\nBackup: %s\n' "$path" "$destination" "$backup"
}
