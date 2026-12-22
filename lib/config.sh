#!/usr/bin/env bash

create_config() {
	local path="$1"
	local has_changes=false
	local dir
	local -a config_dirs
	local status="$PATH_VALID"

	config_dirs=("${path}"/{files,backups})
	for dir in "${config_dirs[@]}"; do
		check_directory_existence "$dir" || status=$?

		case "$status" in
		    "$PATH_VALID")
		        continue
		        ;;
		    "$PATH_NOT_FOUND")
		         ensure_directory "$dir"
				 echo "Created directory: $(basename "$dir")"
				 has_changes=true
		        ;;
		    "$PATH_TYPE_MISMATCH")
				echo "Error: expected a directory at $dir" >&2
				return 1
		        ;;
		esac
		status="$PATH_VALID"
	done

	local config_file="${path}/config"
    check_file_existence "$config_file" || status=$?
    case "$status" in
	    "$PATH_VALID")
				show_status_and_exit_code "$has_changes"
	        ;;
	    "$PATH_NOT_FOUND")
	         ensure_file "$config_file"
			 echo "Created file: $(basename "$config_file")"
			 has_changes=true
	        ;;
	    "$PATH_TYPE_MISMATCH")
			echo "Error: expected a file at $config_file" >&2
			return 1
	        ;;
	esac

    show_status_and_exit_code "$has_changes"
}


show_status_and_exit_code(){
	local has_changes="$1"

	echo -e "\n"
	if ! "$has_changes"; then
		echo "$APP_NAME is already initialized"
	else
		echo "$APP_NAME initialized successfully."
	fi
	exit 0
}
