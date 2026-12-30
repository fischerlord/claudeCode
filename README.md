# Claude Code

My personal Claude Code setup: global instructions, a status line, mods, and skills.

## Contents

| Path | What it is |
| --- | --- |
| `CLAUDE.md` | Global instructions (response style, ADHD mode, Windows/Linux machine notes). |
| `statusline/statusline.sh` | Neon status line: model, context meter + %, 5-hour and weekly usage %, session name. |
| `mods/name-session/` | Mod that asks what to name the session after the first prompt. |
| `skills/fischer-design-systems/` | Skill with my design principles for any UI work. |

## Setup

### CLAUDE.md
My personal Claude.md as I like it. Contains my preferred coding process, how I want agents to act and respond, and some quirks. Constantly evolving.

### Status line
A colorful statusline with Model, Context, 5hr usage limit, weeklly usage limit, and session name. 
Needs `bash` and `jq` (Git Bash works on Windows).

1. Copy `statusline/statusline.sh` to `~/.claude/statusline.sh`.
2. Add to `~/.claude/settings.json`:
   ```json
   "statusLine": { "type": "command", "command": "bash ~/.claude/statusline.sh" }
   ```

Percentages turn yellow at 50% and red at 80%.

### name-session mod
On the first prompt of a session, asks for a name. Options are the first few words of the prompt or today's date. Esc skips it. Slash commands and already-named sessions are left alone.

Load `mods/name-session/` as a Claude Code plugin. Tests: `mods/name-session/hooks/register.test.ts`.

### fischer-design-systems skill
Loads on its own for UI work, or type `/fischer-design-systems`.

Link `skills/fischer-design-systems/` into `~/.claude/skills/`. On Windows:
```powershell
New-Item -ItemType Junction -Path "$HOME\.claude\skills\fischer-design-systems" -Target "F:\code\claudeCode\skills\fischer-design-systems"
```
