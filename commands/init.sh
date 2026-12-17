#! /usr/bin/env bash

init() {
	local dotly_path="${DOTLY_HOME:-$HOME/.dotly}"
	echo "Initializing $APP_NAME..."

	create_config "$dotly_path"
}
