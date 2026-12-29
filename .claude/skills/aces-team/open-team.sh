#!/bin/bash
#
# Opens a macOS Terminal tab for each aces agent and starts its Claude Code session there, named for
# its bucket and started as its .claude/agents type. The command is kept short, because Terminal
# titles a tab with the running command and its arguments: a prompt there would push the agent's
# name out of the tab. Each agent reads its handoff note when it is first spoken to; the
# coordinating session starts it with a message, by name.
# Remote Control is on in each, so that Jay can reach it from another device.
#
# Usage: open-team.sh [--restart] [aircraft] [engine] [flight] [maps] [scenarios] [website]    (all six by default)
#
# A bucket whose session is running is skipped, unless --restart, which ends that session and
# closes its tab first. Tabs need Terminal to be allowed to control the computer (System Settings >
# Privacy & Security > Accessibility); without it, each session opens in a window of its own.

set -u

repo="${ACES_QUETOO:-$HOME/Coding/quetoo}"

restart=0
if [ "${1:-}" = "--restart" ]; then
	restart=1
	shift
fi

buckets=("$@")
if [ ${#buckets[@]} -eq 0 ]; then
	buckets=(aircraft engine flight maps scenarios website)
fi

for bucket in "${buckets[@]}"; do
	case "$bucket" in
		aircraft) name=Aircraft ;;
		engine) name=Engine ;;
		flight) name=Flight ;;
		maps) name=Maps ;;
		scenarios) name=Scenarios ;;
		website) name=Website ;;
		*) echo "Unknown bucket: $bucket (aircraft, engine, flight, maps, scenarios or website)" >&2; exit 1 ;;
	esac

	pid=$(pgrep -f "claude --agent aces-$bucket( |$)" | head -1)
	if [ -n "$pid" ]; then
		if [ $restart -eq 0 ]; then
			echo "$name is already running"
			continue
		fi

		tty="/dev/$(ps -o tty= -p "$pid" | tr -d ' ')"
		kill "$pid"
		while kill -0 "$pid" 2> /dev/null; do
			sleep 0.2
		done

		# the tab's shell remains: tell it to exit, which closes the tab
		osascript -e "tell application \"Terminal\"
			repeat with w in windows
				repeat with t in tabs of w
					if tty of t is \"$tty\" then do script \"exit\" in t
				end repeat
			end repeat
		end tell" > /dev/null 2>&1
		echo "$name stopped"
		sleep 0.5
	fi

	command="cd '$repo' && claude --agent aces-$bucket -n $name --remote-control $name"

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
