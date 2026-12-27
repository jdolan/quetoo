#!/bin/bash
#
# Opens a session that polishes one aircraft, in a macOS Terminal window of its own, with Remote Control on, so that Jay
# sees it at claude.ai/code and in the app. The coordinating session then starts it with a message, by its name.
#
# Usage: open-polish.sh <fable|sonnet|opus> <name>       as: open-polish.sh sonnet "Albatros B.II"
#
# The session is named "Polish <name>". One that is running already is left alone.

set -u

repo="${ACES_QUETOO:-$HOME/Coding/quetoo}"

if [ $# -ne 2 ]; then
	sed -n '3,9p' "$0" | sed 's/^# \{0,1\}//'
	exit 1
fi

model="$1"
name="Polish $2"

case "$name" in
	*[\'\"\\]*) echo "No quotes or backslashes in a name: $name" >&2; exit 1 ;;
esac

if pgrep -f "claude --agent aces-polish .*$name" > /dev/null; then
	echo "$name is already running"
	exit 0
fi

command="cd '$repo' && claude --agent aces-polish --model $model --permission-mode auto -n '$name' --remote-control '$name'"

osascript -e "tell application \"Terminal\" to do script \"$command\"" > /dev/null && echo "$name opened, on $model"
