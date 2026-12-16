#! /usr/bin/env bash

init() {
	local has_changes=false
	local dotly_path="${DOTLY_HOME:-$HOME/.dotly}"
	echo "Initializing Dotly..."

	local -a config_dirs
	config_dirs=("${dotly_path}"/{files,backups})
	for dir in "${config_dirs[@]}"; do
	    if [[ -d "$dir" ]]; then
	        continue
	    fi

	    if [[ -e "$dir" || -L "$dir" ]]; then
	        echo "Error: expected a directory at $dir" >&2
	        return 1
	    fi

	    mkdir -p "$dir" || return 1

	    echo "Created directory: $(basename "$dir")"

	    has_changes=true
	done

	local config_file="${dotly_path}/config"

	if [[ -f "$config_file" ]]; then
    	:
	elif [[ -e "$config_file" || -L "$config_file" ]]; then
	    echo "Error: expected a file at $config_file" >&2
		return 1
	else
	    touch "$config_file" || return 1
	    echo "Created file: config"
	    has_changes=true
	fi

	echo -e "\n"
	if "$has_changes"; then
		echo "Dotly initialized successfully."
	else
		echo "Dotly is already initialized"
	fi
}
