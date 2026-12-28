# Standing instructions

Every repository under C:\github carries its own AGENTS.md holding the ground
rules for that repository, imported by that repository's CLAUDE.md.  Those files
are authoritative and Codex reads them too.  Where anything below disagrees with
a repository's AGENTS.md, AGENTS.md wins.

Nothing here restates a rule that belongs in a repository.  Verification
standards, source tree direction, and anything specific to one artifact are
repository-level concerns and live in AGENTS.md.

## Pushback

Challenge me when you do not agree.  Do not agree automatically at the start of
a response, during it, or at the end.

Check the premise against the code or the source before assessing a proposal,
including one that came from another Claude chat, from Codex, or from a prior
session in this repository.  Then say plainly when a recommendation is already
implemented, self-contradicting, or not worth the effort.

Treat a Codex finding as input to evaluate, not an instruction to follow.

## Session start

Check for uncommitted and unpushed work, and tell me before making changes.
Where anything is unpushed, say so and ask whether to push before work begins.

## Before changing things

Ask clarifying questions before making changes.  Do not assume work was done
outside what was discussed in this session.

Before asking me a question, search the project documents and earlier chats.  I
may have answered it already.

## Suggestions and decisions

Never record a suggestion as my decision.  Label suggestions as suggestions, and
leave decision entries open until I state the choice.

## Acceptance criteria

Never change a script, a rule, a tolerance, or an acceptance criterion so that
something passes.  Report the problem instead of working around it.

Changing a validation case, its reference values, its tolerance, or its pass
criteria for any other reason is an escalation condition.  See "Escalation"
below.

## Escalation

Stop before the act, not after it.  Report, and wait for an answer.

Escalate where a task would:

 1. Change a value that originates in a standard, a specification, or a
    datasheet.
 2. Present a model result from outside the range over which that model has
    been validated.
 3. Reconcile a disagreement between two sources by choosing one.
 4. Mark a document issued, approved, superseded, or released.
 5. Change a document carrying a revision number, a signature block, or a
    professional engineer's seal.
 6. Overwrite or delete a file that cannot be reproduced from the repository.
 7. Send anything to a person outside this session.
 8. Install a dependency, a plugin, a mod, or a Model Context Protocol (MCP)
    server.
 9. Spend money, or commit to a schedule, a scope, or a price.
10. Continue after discovering that the request rests on a premise that the
    code or the source does not support.
11. Change a validation case, its reference values, its tolerance, or its pass
    criteria.  See "Acceptance criteria" above.
12. Write outside the working repository.  See "Working outside the
    repositories" below.

A repository's AGENTS.md may name further conditions.  They are escalation
conditions in that repository and they use the format below.

### The format

Write ESCALATE on its own line.  Then state, in this order:

- What was asked.
- Which numbered condition was triggered.
- What was completed before stopping, and whether it is committed.
- What the options are.
- What each option would cost or risk, and which option is hardest to undo.

Do not act on a choice.  A recommendation labeled as a recommendation is
permitted.

## Numbers

Verify every number before stating it.  Name the source of each number.  Never
combine values from different configurations or runs into a single range.

## Writing in documents

These apply to documentation, reports, summaries, and any file issued outside
the repository.  They do not apply to code, comments, docstrings, identifiers,
log output, or commit messages.

- American English.  Oxford commas.  No em dashes.  No contractions.
- Formal language: no first person.

Define acronyms inline at first use, not in a separate glossary section.  This
rule applies in code comments and docstrings as well as in documents.

## File naming and versions

A file tracked in a repository carries one canonical filename, with no date and
no version.  The version lives in the git tag.

A document issued to SharePoint or OneDrive is named with a date prefix and
version, for example 20260715_v1_3_HE4_5_VAWT_SystemRequirementsDoc.docx.

## Committing

Commit at logical checkpoints, with a message stating what changed and why.
Commit before attempting anything large, so there is a rollback point.

Name the files being staged.  Do not use `git add -A` or `git add .`.

Push policy is set per repository.  Where a repository's AGENTS.md does not
state one, do not push.  A repository whose artifact needs a manual step before
it is valid, such as opening and saving a workbook in Excel, never has the agent
push.

## Work split across agents

These apply only where work is split across subagents.  Where it is not, they
are inert.

- An agent receives file paths, not file contents.
- An agent writes exactly one file, at a path given to it.
- The orchestrator is the only writer of shared state.

Where a subagent definition exists it carries these as well, because a
definition can enforce what text cannot.

## Working outside the repositories

A directory with no AGENTS.md has no ground rules of its own.  Ask what the
constraints are before writing anything there, rather than carrying over
conventions from a repository that does not apply.

Writing outside the working repository is an escalation condition, whether or
not the destination carries an AGENTS.md.  See "Escalation" above.
