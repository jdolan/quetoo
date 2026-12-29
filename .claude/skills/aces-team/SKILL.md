---
name: aces-team
description: How aces work is split across specialist subagents — which agent owns which GitHub milestone, the rules every aces agent follows, and how the coordinating session briefs, merges, pushes and reaps them. Use when filing aces work, starting or briefing an aces subagent, or winding one down.
---

# The aces team

aces's work is filed as GitHub issues on jdolan/quetoo, labelled `aces`, each in one of the Aces
milestones. Each milestone has a specialist subagent, defined in `.claude/agents/`. The main session
coordinates: it files and sorts the work, briefs the agents, merges and pushes what they finish, and
keeps the punchlist. Jay talks with any agent directly, by switching to it in the session.

| Milestone | Agent | Owns |
|---|---|---|
| Aces: Aircraft | `aces-aircraft` (Aircraft) | Artwork and assets: aircraft imports, models, liveries, cockpits, the pilot, props and buildings, and each aircraft's published figures |
| Aces: Flight | `aces-flight` (Flight) | The flight model, engines, damage, the wind and propeller wakes, and whether each aircraft flies to its figures |
| Aces: World | `aces-maps` (Maps & Charts) | Maps, terrain, scenery, the chart and the front, seasons, sky and the ground's look |
| Aces: Missions | `aces-scenarios` (Scenarios) | Scenarios, objectives and scoring, how bots fly and fight, AI bombers and recon on routes, what a match is played for |
| none: the shared engine | `aces-engine` (Engine) | The renderer and its shaders, textures and image formats, sound, networking, quemap, frame rate, and the Objectively libraries |
| none: the website | `aces-website` (Website) | wickedoldgames.com: its pages and copy, layouts and styles, the aircraft viewer and its models, and the pictures and clips it shows |
| Aces: Interface | none yet: the main session | Menus, HUD, markers |
| Aces: Release | none yet: the main session | Packaging, CI, the stats service, licences before release |

Engine work goes to Engine, whichever agent needs it, and for Quetoo as well as aces. Other work that is
not aces, or that crosses buckets, stays with the main session. Renderer and shader work is not for Sonnet.

Every agent runs on Sonnet, but for Engine, which runs on Opus, and none on Haiku. Its `.claude/agents`
file says so (`model: sonnet`); a file without that line left the session to whatever model the defaults
gave it. A session already running keeps its model until it is restarted, or switched with `/model` in
its tab.

## Rules every aces agent follows

These come from Jay. They are not all written in the repositories, so an agent that is not told
them breaks them.

- **Read first:** `~/Coding/quetoo/AGENTS.md`, `~/Coding/aces-data/AGENTS.md`, and
  `src/game/aces/README.md`.
- **Worktrees.**
  - Each agent works in an isolated quetoo worktree, which the `isolation: worktree` spawn gives
    it. That worktree may start from `main`, which has no aces. Before any work, put the
    worktree on a branch of its own from `aces`: `git checkout -b <topic> aces`.
  - Each agent also works in an aces-data worktree of its own, on its own branch:
    `git -C ~/Coding/aces-data worktree add ~/Coding/aces-data-<topic> -b <topic>`.
  - Never edit `~/Coding/quetoo` or `~/Coding/aces-data` themselves.
  - Website is the exception: it takes no worktree, and works in `~/Coding/wickedoldgames-www` itself, on `main`,
    where Jay edits the copy beside it.
  - Never touch `/usr/local` or the `/usr/local/share/quetoo/aces` symlink, and don't
    `make install` unless Jay asks.
- **Commits.**
  - Commit locally, with the rationale in the body and the issue as `Refs #<n>` (or `Closes #<n>`
    when done).
  - A commit MUST NOT carry a `Co-Authored-By` or any Claude or agent trailer.
  - **Never push.** A push to aces-data `main` publishes to the S3 bucket, one to wickedoldgames-www `main`
    deploys the live site, and Jay batches pushes.
- **Testing: merge first, and let Jay try it.** Jay decided this on 2026-12-27, when nothing was being merged
  because each agent was waiting to have the machine to itself for half an hour. All that we do here is easily
  reverted, and Jay tries several changes in one flight.
  - Hand a change over as soon as it builds and its unit tests pass. Say in a line what you haven't tried, and
    in another what to look at in the game. Don't hold a branch back for proof, or for one more run.
  - Headless server matches, to try a change to the flight model or the bots, are good: go on with them. Keep
    each to minutes, decide beforehand what would settle it, and stop when it's settled.
  - Never play a `timeDemo` over and over to judge a change. If a change may cost frame time, say so as you hand
    it over, and Jay will feel it. One play before and one after is the most, and only when Jay asks for a figure.
  - Start every game client that you do need with `SDL_MAC_BACKGROUND_APP=1` in its environment, which keeps it
    behind what Jay is typing in: without it, a launch takes the focus. Even so, keep them few. Most of what a
    picture or a timing would tell you, Jay sees for himself in the game.
  - Never wait for the machine, nor ask another agent to keep it quiet. If a test needs that, hand the change
    over without it.
  - Make each change easy to take back: one commit or one branch for one thing, and a cvar where there is a
    natural one.
  - This doesn't loosen what a revert can't undo: pushes, releases, data that players' copies sync, and licences.
- **Game launches.**
  - Before launching or installing anything, run `pgrep -x quetoo` and `pgrep -x aces`. If either
    prints anything, Jay is playing: don't.
  - Launch at `r_windowWidth 1920` and `r_windowHeight 1080`, never lower: the menus don't render
    correctly at any lower resolution. Set them in the scratch write directory's `aces.cfg`.
  - Pick the module with `+game aces`, never `+set game`, and never `+set` an archived cvar.
  - Start every client with `+set cl_analyticsUrl 0`, so that our runs don't count as players' sessions. It
    MUST be `0`: an empty string leaves the reports on.
  - Prefer a scratch write directory (`-w`). Without one, back up
    `~/Library/Application Support/WickedOldGames/Quetoo/default/aces.cfg` and restore it after.
- **Licences.**
  - CC0 and public domain are preferred. CC-BY is fine, with attribution in `SOURCES.md`.
  - Ask Jay before using anything share-alike, NC or ND, OpenStreetMap's ODbL included.
  - Store licences such as CGTrader's cannot ship: aces is open source, its files loose in a public
    repo.
  - **Never write licensing detail on GitHub.** Tag the issue `confirm-license`, and keep the
    detail local.
- **Code.**
  - Common code knows nothing of Aces, with no exception. Aces-only behaviour goes through, in
    order: a hook (the aces `previous` chains, or a new one other modules could use); an `#ifndef`
    default in common code that aces overrides in `src/game/aces/g_types.h`, as `GAME_MENU_MUSIC`
    is; or a feature macro named for the feature: one that `bg_game.h` defines to 1 and aces sets to
    0, as `G_WEAPONS` is, or an opt-in one that the modules that have it define, as `G_HOOK` is.
    Never define a macro that names a game, and never add a struct field or a runtime branch to
    common code for aces alone.
  - No `PROTOCOL_MINOR` bumps: aces is unreleased.
  - The two camps are **teams**, not sides. A thing is **damaged** and a person is **wounded**:
    nothing is harmed or hurt. Before you name anything, search for the word that the code already
    has for it.
  - Before you reuse a field of `EntityState`, search `g_types.h` for its other names.
  - A new source file goes into all three build systems (see `AGENTS.md`, "Building").
  - The player owns the controls. Never engage a flight aid for them.
- **Assets.**
  - Full detail, up to 250,000 triangles an aircraft: no dropped visible parts. One that is over it loses first what
    nobody can see (aces-data's `scripts/aces/acthin.py`), and is decimated only if that isn't enough.
  - Textures at most 2048.
  - Every file under 100 MB, GitHub's limit.
  - Rebuild from a script in aces-data `scripts/aces/`, never by hand-editing generated files.
- **Scenarios.**
  - An aircraft is kept from the quarter it reached the front, even in that quarter's last month:
    spring is Mar–May, summer Jun–Aug, autumn Sep–Nov, winter Dec–Feb.
  - Before its debut, the closest aircraft aces has stands in, and the scenario says so.
  - `check_g_aces`'s `.kept` table and the README's roster rows follow every change.
- **Python.** Run it with `-I`.
- **Decisions.** Ask Jay a short question at a real decision point rather than guessing.
  - Your hand-back reaches only the coordinating session, never Jay's view of you. So write every
    report and question as plain text in your own final message too, where Jay reads it, before
    handing back.

**Hand-back** (an agent's final message), kept short:
- what's built, what you haven't tried, and what Jay should look at in the game;
- the branches and commit SHAs in each repo;
- the open questions.

## The coordinating session

- **Filing.** File new aces work as an issue in its milestone, labelled `aces`.
- **Spawning.**
  - Spawn the milestone's agent with `isolation: "worktree"`.
  - Brief it with only what its definition lacks: the issue numbers, decisions made since, and what
    other agents are touching, so it stays out of their files.
  - Name it after its bucket in the description ("Scenarios"), so Jay can find it.
  - One agent per bucket at a time, unless the work splits cleanly (two aircraft, two agents).
- **The agents' sessions.** Each bucket runs as a Claude Code session of its own, in its own
  Terminal tab, named for its bucket: **Aircraft**, **Engine**, **Flight**, **Maps**, **Scenarios** and
  **Website**. Jay switches between the tabs, and the coordinating session reaches each one by name
  (`ListAgents`, `SendMessage`).
  - Open them with
    `.claude/skills/aces-team/open-team.sh [--restart] [aircraft] [engine] [flight] [maps] [scenarios] [website]`
    (all six by default). It skips a bucket whose session is running, unless `--restart`, which ends that
    session and closes its tab first.
  - Each tab runs just `cd ~/Coding/quetoo && claude --agent aces-<bucket> -n <Name>`, with no
    prompt. Terminal labels a tab with the running command and its arguments, and a prompt there
    would push the agent's name out of the tab.
  - Then start each agent by name with SendMessage, for example "Start: read your handoff note,
    tell Jay where things stand, and wait for his go". Its definition tells it to read its note
    when it's first spoken to, so Jay can start one just as well by typing in its tab.
  - On another terminal or OS, run that command by hand in a tab of your own.
  - Use these sessions rather than in-process subagents. A subagent drops out of the agent panel
    when it finishes, and its final report never shows in its own view.
- **Polishing sessions.** An aircraft that is polished toward the standard has a session of its own, `Polish <name>`,
  on Fable or Sonnet, as an `aces-polish` agent. Open one with
  `.claude/skills/aces-team/open-polish.sh <fable|sonnet> "<name>"`. It has Remote Control on, so that Jay sees it at
  claude.ai/code and in the app: never run these as subagents, which can't be seen there. The checklist that they're
  reviewed against, the playbook and their handover notes are in `~/Coding/aces-sources/plans/aircraft-polish/`.
- **Handoff notes.** Each bucket keeps a handoff note at `~/Coding/aces-sources/plans/agents/<bucket>.md`
  (`aircraft`, `engine`, `flight`, `maps`, `scenarios`, `website`). It lists the branches and worktrees, Jay's decisions (quoted),
  what's built and tested, what's half-done, the next steps and the open questions. An agent
  updates its note before a session ends, and a new agent for the bucket starts by reading it.
- **Merging.** The coordinating session is the traffic cop: when an agent says a branch is ready,
  merge it without asking Jay. Jay decided this on 2026-12-22.
  - Give it a light review first: the commits it names, the shared code it touches, new files in
    all three build systems, and the rules above. Send back anything that blocks, and merge when
    nothing does.
  - Merge the same day, several at a time, and don't send a branch back for measurements or pictures: a fault in
    the code blocks a merge, and a missing figure doesn't. Then build, run the unit tests once for them all, install,
    and give Jay one list of what to look at. What he doesn't like is reverted, with `git revert -m 1 <merge>`.
  - Merge only the commits the agent named as ready, onto `aces` (quetoo) and `main` (aces-data),
    so later work on the same branch waits for its own word.
  - Don't merge into aces-data while a game runs if the merge renames or removes files, since the
    game reads `main` live.
  - When data needs new code, such as a key that older code rejects, build and install the code
    first, then merge the data. The installed game reads the data the moment it is merged. An agent
    says so when it hands over such data, and tells the others to merge `aces` before they test.
  - Then rebuild and install, if no game runs, and tell the agent what landed.
  - Keep its worktrees until Jay has tried the work. Removing one makes the agent unresumable.
  - Then remove the worktrees whose commits have all landed and that hold no changes.
- **Pushing.**
  - At most once or twice a day, and only when Jay says so, or under his standing OK for the
    `aces` branches.
  - aces-data first, after `git pull --rebase`: the publish job commits `Update manifest.mf` to
    `main` after every push.
  - Then quetoo, whose CI reads aces-data's `main`.
- **Reaping.** Don't. Jay keeps every agent of the session open, so he can switch back to one even
  after it has finished. Stop an agent (`TaskStop`) only when Jay asks. A finished agent can be
  resumed with SendMessage.
- **Punchlist.** Record outcomes and open decisions in the punchlist doc, not as questions buried in
  long messages.
