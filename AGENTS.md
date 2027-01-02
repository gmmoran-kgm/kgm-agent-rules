# kgm-agent-rules

The standing instruction file that Claude Code reads for every repository on this
machine, the chat instruction file for claude.ai, and the templates for starting
a new repository.  It holds nothing else.

`standing-instructions.md` in this repository is the canonical copy.  The file at
`C:\Users\garre\.claude\CLAUDE.md` is a deployed copy of it.  Claude Code reads
the deployed copy, so the deployed copy is what acts and this repository is what
gets reviewed.

## Structure

- `standing-instructions.md` - the standing instructions.  Canonical.
- `claude-instructions.md` - the claude.ai chat instruction field.  Canonical, no deploy target.
- `CLAUDE.md` - this repository's own thin layer, which imports its `AGENTS.md`.
- `templates/AGENTS.md.template` - starting point for a new repository's ground rules.
- `templates/CLAUDE.md.template` - starting point for a new repository's thin layer.
- `tools/check-sync.ps1` - reports whether the deployed copy matches this one.
- `tools/deploy.ps1` - overwrites the deployed copy from this one, then checks.
- `tools/new-repo.ps1` - creates a new repository folder from the templates.

The templates carry a `.template` extension so that no tool mistakes them for
rules governing this repository.

## Ground rules

- Edit `standing-instructions.md` here, never the deployed copy.  An edit made to the deployed
  copy is invisible to review and is overwritten by the next deploy.
- Nothing in `standing-instructions.md` restates a rule that belongs in a
  repository.  See "Where a new rule goes" below for which file a rule belongs
  in, and whether text alone is enough.
- A rule added here takes effect only in a Claude Code session started after the
  deploy.  The file is read at session start.

## Where a new rule goes

Two questions, in order.  Both get an answer.

### Where does the text live?

- The content is the same in every repository: `standing-instructions.md`.
- The content differs from one repository to the next: that repository's
  `AGENTS.md`.
- It is project state, status, or progress: neither file.  State goes stale and
  a rule file is read as authoritative.  A rule file points at the document
  that holds the state; it does not hold the state.
- It is a statement of how a tool already behaves: nowhere.  That is not a
  rule, and it ages with the tool rather than with the work.

A rule that applies in only some repositories but reads identically in each is
universal, and is stated conditionally in `standing-instructions.md`.  The test
is whether the content differs between repositories, not whether every
repository exercises it.

### Is text enough?

- Advisory is acceptable: text alone.
- The rule must hold absolutely: a hook, a permission rule, or a subagent
  definition, in addition to the text and never instead of it.  A refusal with
  nothing written behind it cannot be explained, and what cannot be explained
  gets routed around.

The two questions are independent.  A rule can be universal text and an
enforced block at the same time, and most of the rules that matter are both.

### What each mechanism can judge

| Mechanism | Fires | What it can judge |
|---|---|---|
| Text in a rule file | Read at session start | Anything, advisory only |
| `autoMode.soft_deny` in `settings.json` | Tool call, auto mode only | A condition stated in words |
| Claude Code hook | Tool call, every mode | A command or a path |
| Git pre-commit hook | At commit | The staged tree |
| Refusal inside a script | When the script runs | Its own inputs |

A rule whose content varies by repository and that must also hold absolutely
needs a hook that reads that repository's `AGENTS.md`, not one that hard-codes
the answer.  Push policy is the case in point: some repositories permit pushing,
so a hook blocking every push is wrong in those.

`C:\Users\garre\.claude\settings.json` is not under version control and has
no deploy or sync check.  Anything placed there is invisible to review until
that changes.

## Order of operations

1. Edit `standing-instructions.md` in this repository.
2. Commit.
3. Deploy.
4. Start a new Claude Code session.

## Verification

    powershell -ExecutionPolicy Bypass -File tools\check-sync.ps1

A non-zero exit means the deployed copy and this repository disagree.  Resolve
that before trusting either one.

## Starting a new repository

    powershell -ExecutionPolicy Bypass -File tools\new-repo.ps1 -Name <repo-name>

That creates the folder under `C:\github`, initializes it on `main`, sets the
author identity from this repository so it is configured in one place, and copies
both templates with the `.template` extension removed.  It commits nothing,
because the templates are filled in first.  The script prints the remaining steps.

This repository is not a GitHub template repository and should not be marked as
one.  That feature copies the whole repository, which would put a second copy of
`standing-instructions.md` and the deploy tools into every new project.

## Push policy

Never push.  Garrett pushes.  Commit and stop.

## Do not

- Edit `C:\Users\garre\.claude\CLAUDE.md` by hand.
- Add a repository-specific rule to `standing-instructions.md`.
- Add project state, status, or progress to any file here.  State goes stale, and
  a rule file is read as authoritative.
