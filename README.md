# Modus

![How the plugin works: your rules load at every session start; briefs, memory, skills, evals and taste feed the model; reviews of your sessions keep those five current.](assets/how-it-works.png)

A plugin for Claude Code and Codex, for one way of working:

- every task starts with a brief and the proof of done the user names
- a memory pass ends every task
- handoffs keep long work going across fresh sessions
- a taste file and a taste review run before anything important is shown
- skills are built from finished jobs, then tested with evals
- nightly and weekly reviews propose fixes and change nothing themselves

The agreement loads at the start of every session through a SessionStart hook. That works where a plugin `CLAUDE.md` would not, since Claude Code does not load one from a plugin. Codex reads the same plugin files, so one install source serves both.

## What is where

| Layer | Holds | Location |
|---|---|---|
| Plugin | The agreement, skills, templates | This repo |
| Project | Hard rules, briefs, backlog, inbox, friction, handoffs, reviews, routines | `.claude/CLAUDE.md` and `.claude/workflow/` in each project |
| Person | Your own rules, taste, voice, inspiration, skill corrections, plugin skill evals | The `person_dir` option, default `~/Documents/modus/me` |

Project memory stays where Claude Code keeps it. Codex uses that same folder when it exists, so both tools share one memory; otherwise it uses `memory/<project>` in the person folder.

## Install

Turn it on per project, so it loads only where you want it:

```bash
claude plugin marketplace add <owner>/<repo>
```

```bash
cd <your project> && claude plugin install modus@modus --scope local
```

Start a session there and run `/modus:setup`.

### Codex

```bash
codex plugin marketplace add <owner>/<repo>
```

```bash
codex plugin add modus@modus
```

Codex runs a plugin's hook only after you approve it once, so approve the modus SessionStart hook when Codex asks. Then ask for the modus setup skill in a project. Codex has no plugin options: set `CLAUDE_PLUGIN_OPTION_PERSON_DIR` in your environment to move the person folder. Codex support is new and tested with Codex CLI 0.146.

To try it without installing:

```bash
claude --plugin-dir <path to this repo>/plugins/modus
```

## Repo layout

```
.claude-plugin/marketplace.json   the marketplace, listing one plugin
plugins/modus/        the plugin
  .claude-plugin/plugin.json
  hooks/                          SessionStart hook that loads the agreement
  agreement/core.md               the rules loaded at session start
  skills/                         setup and the six workflow skills
  templates/                      files setup copies into projects and the person folder
assets/                           the diagram above
```

## Skills

Call them as `/modus:<name>` in Claude Code, or ask for them by name in Codex.

| Skill | Use it for |
|---|---|
| `/modus:setup` | Create the project and personal files; offer the scheduled reviews |
| `/modus:handoff` | A one-page handoff for a fresh session |
| `/modus:taste-review` | Check work against your taste file before showing it |
| `/modus:skill-from-job` | Turn a finished job into a project skill |
| `/modus:skill-eval` | Build or run an eval for a skill |
| `/modus:nightly-review` | Propose fixes from the day's corrections |
| `/modus:weekly-review` | Check memory, pick a friction item, show the trend |

## Limits

- The hook output is capped at 10,000 characters by Claude Code (Codex passed 29,500 in a test). The agreement is about 6,200; keep `rules.md` under 2,500. The hook warns when the total passes 9,500.
- A plugin cannot ship scheduled tasks. Setup offers to create them per project, in one tool only: each review reads both Claude Code and Codex sessions. The review script needs `python3`.
- Under Codex the hook also prints the project's `.claude/CLAUDE.md`, because Codex does not load it. Codex's sandbox blocks writes to `.git/`, so setup there can't add the git exclude line.
- Plugin files are replaced on update, so corrections and evals for these skills live in the person folder.

## License

MIT. See [LICENSE](LICENSE).
