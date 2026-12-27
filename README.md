# kgm-agent-rules

Standing instructions for Claude Code and Codex, and templates for new
repositories.

`standing-instructions.md` here is canonical.  `C:\Users\garre\.claude\CLAUDE.md` is deployed
from it.

Deploy:

    powershell -ExecutionPolicy Bypass -File tools\deploy.ps1

Start a new repository from the templates:

    powershell -ExecutionPolicy Bypass -File tools\new-repo.ps1 -Name <repo-name>

Check that the deployed copy matches:

    powershell -ExecutionPolicy Bypass -File tools\check-sync.ps1

See AGENTS.md for the rules governing this repository.
