#!/bin/bash
#
# Opens a macOS Terminal tab for each aces agent and starts its Claude Code session there: named
# for its bucket, started as its .claude/agents type, and told to read its handoff note.
#
# Usage: open-team.sh [aircraft] [maps] [scenarios]    (all three by default)
#
# A bucket whose session is already running is skipped. Tabs need Terminal to be allowed to control
# the computer (System Settings > Privacy & Security > Accessibility); without it, each session
# opens in a window of its own instead.

set -u

repo="${ACES_QUETOO:-$HOME/Coding/quetoo}"
notes="$HOME/Coding/aces-sources/plans/agents"

buckets=("$@")
if [ ${#buckets[@]} -eq 0 ]; then
	buckets=(aircraft maps scenarios)
fi

for bucket in "${buckets[@]}"; do
	case "$bucket" in
		aircraft) name=Aircraft ;;
		maps) name=Maps ;;
		scenarios) name=Scenarios ;;
		*) echo "Unknown bucket: $bucket (aircraft, maps or scenarios)" >&2; exit 1 ;;
	esac

	if pgrep -f "claude --agent aces-$bucket " > /dev/null; then
		echo "$name is already running"
		continue
	fi

	prompt="Read $notes/$bucket.md, then tell Jay in a few lines where things stand and what you need from him. Wait for his go before you build anything."
	command="cd '$repo' && claude --agent aces-$bucket -n $name \\\"$prompt\\\""

	if osascript \
		-e 'tell application "Terminal" to activate' \
		-e 'tell application "System Events" to keystroke "t" using command down' \
		-e 'delay 0.6' \
		-e "tell application \"Terminal\" to do script \"$command\" in front window" > /dev/null 2>&1; then
		echo "$name opened in a new tab"
	else
		osascript -e "tell application \"Terminal\" to do script \"$command\"" > /dev/null
		echo "$name opened in a new window (Terminal may not control the keyboard)"
	fi

	sleep 1
done
