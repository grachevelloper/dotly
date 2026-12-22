#!/usr/bin/env bash
set -eu
cli="$(cd "$(dirname "$0")/.." && pwd)/bin/dotly"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
export HOME="$PWD" DOTLY_HOME="my storage"
mkdir src mock
"$BASH" "$cli" init >/dev/null
"$BASH" "$cli" status >/dev/null

cat > mock/ln <<'MOCK'
#!/bin/bash
case "$MODE" in
	INT|TERM) kill -s "$MODE" "$PPID" ;;
	collision) echo new > "$3" ;;
esac
exit 1
MOCK
chmod +x mock/ln

for mode in normal occupied broken backup failure collision TERM INT; do
	name="my $mode"
	src="src/$name"
	dst="$DOTLY_HOME/files/$name"
	copy="$DOTLY_HOME/backups/$name"
	echo original > "$src"
	expected=1
	search="$PWD/mock:$PATH"
	case "$mode" in
		normal) expected=0; search="$PATH" ;;
		occupied) echo old > "$dst" ;;
		broken) ln -s missing "$dst" ;;
		backup) echo old > "$copy" ;;
		TERM) expected=143 ;;
		INT) expected=130 ;;
	esac
	rc=0
	MODE="$mode" PATH="$search" "$BASH" "$cli" add "$src" >out 2>err || rc=$?
	echo "$mode: $rc"
	[[ $rc == "$expected" ]] || { cat err; exit 1; }
	case "$mode" in
		normal) [[ -L "$src" && "$src" -ef "$dst" ]]; cmp "$src" "$copy" ;;
		occupied) [[ ! -e "$copy" && $(cat "$dst") == old ]] ;;
		broken) [[ ! -e "$copy" && -L "$dst" ]] ;;
		backup) [[ $(cat "$copy") == old && ! -e "$dst" ]] ;;
		collision) [[ $(cat "$src") == new && $(cat "$dst") == original ]]; grep -F "$dst" err ;;
		*) [[ ! -L "$src" && ! -e "$dst" && $(cat "$src") == original ]]; cmp "$src" "$copy" ;;
	esac
done
