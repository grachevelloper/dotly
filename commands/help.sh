#!/usr/bin/env bash

show_help() {
	echo "Dotly - Dotfiles Manager"
	echo -e "Usage\n\tdotly <command> [options]"
	echo Options:

	printf "  %-17s %s\n" "-h, --help" "Show help"
	printf "  %-17s %s\n" "-v, --version" "Show version"
	printf "  %-17s %s\n" "-v, --init" "Initialize dotfiles storage "
}
