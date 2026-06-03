# claude-journal-skill

Two Claude Code skills, `journal` and `therapy`, that share one self-learning brain on disk. They run inside your Claude Code session on your subscription, so there is no API key and no per-token billing.

- **`/journal`** is a reflective companion. It listens, reflects, asks one good question, and captures dated entries.
- **`/therapy`** is active: CBT-style reframing, Socratic questioning, emotion labeling, grounding, and one concrete next step.

Both load the same memory at `~/.journal`, so they already know you and get better at responding to you over time. They are also format-compatible with the standalone [`claude-journal`](https://github.com/0xdeadd/claude-journal) CLI: corrections and entries written by any of the three are read by all of them.

## The brain

Everything lives in `~/.journal` (override with the `CLAUDE_JOURNAL_DIR` env var):

```
~/.journal/
  corrections.md            # self-learning rules: how to respond to YOU
  entries/
    YYYY-MM-DD-<slug>.md    # one file per entry
```

- **corrections.md** is the skill's private notes on how to respond to you specifically. Each correction is a behavioral instruction it learned from a past conversation, treated as higher priority than the model's defaults. You can edit, reorder, or delete them at any time. Sections are `## ` headers.
- **entries/** are your dated journal entries. The skills can append new ones (the CLI does not write entries itself, so this is added value).

The skills only ever propose a correction or save an entry after showing it to you and getting a yes.

## Install

```sh
./install.sh
```

This copies `skills/journal` and `skills/therapy` into `~/.claude/skills/`. Restart Claude Code (or start a new session) and `/journal` and `/therapy` are available in any project. To update after editing, run it again.

To uninstall, remove `~/.claude/skills/journal` and `~/.claude/skills/therapy`.

## Usage

Run `/journal` or `/therapy` in any Claude Code session. The skill loads your brain, talks in your voice, and asks before saving any entry or correction. You can pass a starting line as an argument, for example `/therapy I keep spiraling about the call tomorrow`.

To point the skills (and the CLI) at a different brain, set the env var before launching:

```sh
export CLAUDE_JOURNAL_DIR=~/path/to/brain
```

## Privacy

Your corrections and entries are personal and stay on your machine. The skills are instructed never to send them to any external service and never to paste their contents into a commit, PR, issue, or any outward-facing surface. This repository contains no journal data, only the skill definitions.

## Safety

The `therapy` skill is peer-style support from a tool, not professional treatment, and it does not diagnose. For genuine risk of harm it will set the technique work aside and point you to real help (in the US or Canada, call or text 988 for the Suicide and Crisis Lifeline, or 911 for immediate danger; elsewhere, findahelpline.com lists vetted crisis lines by country). If you are struggling, talk to a real person.

## License

MIT, see [LICENSE](./LICENSE).
