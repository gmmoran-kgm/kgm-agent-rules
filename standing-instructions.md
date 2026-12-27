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

## Working outside the repositories

A directory with no AGENTS.md has no ground rules of its own.  Ask what the
constraints are before writing anything there, rather than carrying over
conventions from a repository that does not apply.
