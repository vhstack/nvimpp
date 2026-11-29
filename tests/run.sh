#!/usr/bin/env bash
# Rauchtest für nvimpp (nvim --headless allein endet auch bei Fehlern mit 0)
# Aufruf: [NVIM=/pfad/zu/nvim] bash tests/run.sh, Plugins vorher per "+Lazy! sync"
set -uo pipefail

NVIM=${NVIM:-nvim}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

# Arbeitsverzeichnisse: ohne Git und ein Git-Repo mit C++-Datei
mkdir -p "$WORK/plain" "$WORK/repo"
printf '#include <cstdio>\n\nint main()\n{\n\tstd::printf("nvimpp\\n");\n\treturn 0;\n}\n' >"$WORK/repo/main.cpp"
git -C "$WORK/repo" init -q
git -C "$WORK/repo" add main.cpp
git -C "$WORK/repo" -c user.name=test -c user.email=test@example.invalid commit -qm init

echo "Neovim: $("$NVIM" --version | head -1)"
failed=0

run() {
	local name=$1 dir=$2
	shift 2
	local log="$WORK/$name.log"
	# hooks.lua startet smoke.lua nach VimEnter
	(cd "$dir" && NVIMPP_SCENARIO=$name "$NVIM" --headless \
		--cmd "luafile $ROOT/tests/hooks.lua" "$@") >"$log" 2>&1
	local rc=$?
	if [ $rc -ne 0 ] || grep -qE '^E[0-9]+:|Error in|E5113|stack traceback' "$log"; then
		echo "FAIL  $name"
		failed=1
	else
		echo "ok    $name"
	fi
	# Steuersequenzen entfernen, die Neovim beim Beenden ausgibt
	sed -e 's/\x1b\[[0-9;<>=?]*[a-zA-Z]//g' -e 's/^/      /' "$log"
	echo
}

if [ "$("$NVIM" --headless --clean +'lua io.stdout:write(vim.fn.has("nvim-0.10"))' +qa)" = 0 ]; then
	run tooold "$WORK/plain"
else
	run install "$WORK/plain"
	run dashboard "$WORK/plain"
	run cpp "$WORK/repo" main.cpp
fi

exit $failed
