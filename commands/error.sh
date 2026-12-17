#!/usr/bin/env bash

show_error() {
	local message="$1"

	echo "Error: unknown command '$message'" >&2
	echo "Run '$CLI_NAME --help' for usage." >&2
	return "$STATUS_MISSING"
}
