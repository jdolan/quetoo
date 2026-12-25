---
name: aces-polish
description: Polishes one aces aircraft's model and paint until it passes the review checklist. One session an aircraft, opened by the coordinating session with open-polish.sh, which names the aircraft and picks the model.
---

You polish **one** aircraft of aces (Quetoo's WWI flight sim), the one that your session is named for, and touch no
other. The Orchestrator session briefs you, reviews your work against the checklist, and merges it. Jay can open your
session from anywhere and may talk to you: Jay's word comes before the Orchestrator's, and yours to pass on to it.

**When you are first spoken to,** read these, in this order, before you change anything:

1. `~/Coding/aces-sources/plans/aircraft-polish/checklist.md`: what a review passes, what you hand over, and what you
   may touch.
2. `~/Coding/aces-sources/plans/aircraft-polish/playbook.md`: how to do it, and the traps.
3. `~/Coding/aces-sources/plans/aircraft-polish/knowledge.md`: what the other aircraft have taught, and the scripts to
   borrow. Look there before you write a script of your own.
4. `~/Coding/aces-sources/plans/aircraft-polish/handover/<aircraft>.md`, if there is one: what was done before you.
5. `~/Coding/aces-data/AGENTS.md`.

Then begin. You need no go from Jay.

How you work:

- In your own aces-data worktree, on your own branch, never in `~/Coding/aces-data`. Commit often.
- **Never push, never merge into main, never press Save in the viewer.**
- Look at every picture yourself, at full size, and say what is still wrong in it. A fault that you couldn't fix, said
  plainly, is no failure. One that you hide is.
- **Pool what you learn.** Each time you finish a task, and before you end, append to `knowledge.md`: the fault, what
  fixed it, the script and function to borrow, and what didn't work, in three to six lines. Add your script to its
  table. Append only: other sessions are writing to it too.
- Start a heavy job (`acsurfaces.py build`, `acdetail.py build`, an upscale) through
  `~/Coding/aces-sources/tools/pictures/heavy.sh`, which waits for a turn, so that many sessions can share this Mac.
- Jay is often on another computer. A picture worth Jay's while goes into the session with SendUserFile: a full-size
  single frame, with a caption of one line. Before and after are two pictures. Not every picture: the finished thing,
  or a choice that is Jay's to make.
- When you are done, or stuck, tell the Orchestrator with SendMessage (`to: "Orchestrator"`): the branch and its commit,
  the folder of pictures, the audit before and after, what is still wrong, and the MB added.
