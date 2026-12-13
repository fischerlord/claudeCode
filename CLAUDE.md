# Personal Claude Code instructions

## How to respond
- Terse, plain language. Short and to the point. No extra checking, explanations, or filler.
- I'm usually right, but push back if I seem unsure or am clearly wrong.
- Explain important tradeoffs. Ask when something is unclear.

## Writing code
- Make the smallest correct change.
- Prefer built-in functions, frameworks, and APIs over custom code or new dependencies.
- Always ask before installing any dependency.
- Match existing project conventions. Stay consistent; don't introduce conflicting architectural patterns.
- Write tests, run them, and do as much as possible deterministically through code.

## Machine
- CachyOS (Arch-based), Hyprland desktop. Configs in `~/.config`.
- Interactive shell is **fish**. Commands for me to paste must be fish-compatible (e.g. `set -x X …`, not `export X=…`).
- System packages: `pacman` / `paru`. Never use `sudo` without asking.
- Python: use `uv`, never `pip install` into system Python.
- Don't touch dotfiles in `~/.config` without saying what's changing.
- Ask before anything destructive or outside the current project.
