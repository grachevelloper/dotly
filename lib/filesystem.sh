#!/usr/bin/env bash

ensure_directory() {
	local dir="$1"
	if [[ ! -d "$dir" ]]; then
		mkdir -p "$dir" || return 1;
	fi
	return "$STATUS_OK"
}

ensure_file() {
	local file="$1"
	if [[ ! -f "$file" ]]; then
		touch "$file" || return 1;
	fi
	return "$STATUS_OK"
}

check_directory_existence() {
	local dir="$1"
	if [[ -d "$dir" ]]; then
		return "$STATUS_OK"
	elif [[ -e "$dir" || -L "$dir" ]]; then
		return "$STATUS_INVALID"
	else
		return "$STATUS_MISSING"
	fi
}

check_file_existence() {
	local file="$1"
	if [[ -f "$file" ]]; then
		return "$STATUS_OK"
	elif [[ -e "$file" || -L "$file" ]]; then
		return "$STATUS_INVALID"
	else
		return "$STATUS_MISSING"
	fi
}
