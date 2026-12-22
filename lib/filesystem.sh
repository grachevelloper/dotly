#!/usr/bin/env bash

ensure_directory() {
	local dir="$1"
	if [[ ! -d "$dir" ]]; then
		mkdir -p "$dir" || return 1;
	fi
	return "$PATH_VALID"
}

ensure_file() {
	local file="$1"
	if [[ ! -f "$file" ]]; then
		touch "$file" || return 1;
	fi
	return "$PATH_VALID"
}

check_directory_existence() {
	local dir="$1"
	if [[ -d "$dir" ]]; then
		return "$PATH_VALID"
	elif [[ -e "$dir" || -L "$dir" ]]; then
		return "$PATH_TYPE_MISMATCH"
	else
		return "$PATH_NOT_FOUND"
	fi
}

check_file_existence() {
	local file="$1"
	if [[ -f "$file" ]]; then
		return "$PATH_VALID"
	elif [[ -e "$file" || -L "$file" ]]; then
		return "$PATH_TYPE_MISMATCH"
	else
		return "$PATH_NOT_FOUND"
	fi
}

create_backup() {
	local source="$1" backup="$2"
	if [[ -e "$backup" || -L "$backup" ]]; then
		echo "Error: backup already exists: $backup" >&2
		return 1
	fi
	cp -pn "$source" "$backup" || {
		echo "Error: backup failed: $backup" >&2
		return 1
	}
}

rollback_link() {
	local source="$1" destination="$2"
	# A signal can arrive after ln succeeds but before the EXIT trap is cleared.
	if [[ -L "$source" && "$source" -ef "$destination" ]]; then
		return 0
	fi
	if [[ -e "$source" || -L "$source" ]] ||
		! mv -n "$destination" "$source" || [[ -e "$destination" || -L "$destination" ]]; then
		echo "Error: cannot restore $source. Original: $destination" >&2
		return 1
	fi
}

install_link() (
	local source="$1" destination="$2"
	trap 'exit 130' INT
	trap 'exit 143' TERM
	# Check the actual paths even if a signal arrives immediately after mv.
	trap 'if [[ -f "$destination" && ! -L "$destination" ]]; then rollback_link "$source" "$destination"; fi' EXIT

	if ! mv -n "$source" "$destination" || [[ -e "$source" || -L "$source" ]]; then
		echo "Error: could not move $source to $destination" >&2
		exit 1
	fi
	if ! ln -s "$destination" "$source"; then
		echo "Error: could not create link: $source" >&2
		exit 1
	fi
	trap - EXIT
)
