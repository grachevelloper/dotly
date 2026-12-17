#!/usr/bin/env bash

show_help() {
	echo "Dotly - Dotfiles Manager"
	echo -e "Usage\n\tdotly <command> [options]"
	echo Commands:
	printf "  %-17s %s\n" "init" "Initialize dotfiles storage"
	printf "  %-17s %s\n" "status" "Check storage without modifying it"
	echo Options:

	printf "  %-17s %s\n" "-h, --help" "Show help"
	printf "  %-17s %s\n" "-v, --version" "Show version"
}
