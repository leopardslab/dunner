# For AI agents

This page is for coding agents, and for people who work with them.

## Let your agent install it

Paste this into your agent, inside your project:

```text
Install Dunner and use it in this project. Follow
https://github.com/leopardslab/dunner/blob/master/INSTALL_FOR_AGENTS.md
```

## Tell your agent once

Run this in your project. It adds the instructions to `AGENTS.md`:

```sh
dunner guide >> AGENTS.md
```

For Claude Code, use `CLAUDE.md` instead.

## Rules for agents

1. Do not install tools on the host. No `brew`, `apt`, `npm -g` or `pip install`.
2. Add a Dunner task instead.
3. Pin image versions. Never use `latest`.
4. Before you run a task for the first time, use `--dry-run` and show the user the result.
5. Do not add mounts of the home folder, `~/.ssh`, cloud credentials or the Docker socket, unless the user asks for it.

## The steps

```sh
dunner tasks --json                 # tasks that already exist
dunner recipes --json               # ready-made tasks
dunner add ffmpeg                   # add a recipe
dunner add lint --image node:24-alpine -- npx --yes eslint@9 .
dunner validate --json              # check the file
dunner do lint --dry-run --json     # see what will run
dunner do lint                      # run it
```

Dunner never asks questions and never waits for input.

## Output to parse

`dunner tasks --json`

```json
{"file":"/work/.dunner.yaml","tasks":[{"name":"lint","description":"","steps":1}]}
```

`dunner validate --json`

```json
{"ok":false,"file":"/work/.dunner.yaml","problems":[{"at":"task 'x', step 1","message":"unknown key 'imge'"}]}
```

## Exit codes

| Code | Meaning |
| --- | --- |
| 0 | Success |
| 1 | Dunner could not run it (bad file, Docker not running), or the tool itself exited with 1 |
| 2 | The command line was wrong |
| other | The exit code of your tool |

Messages from Dunner go to standard error and start with `dunner:` or `==>`.

## Things that surprise agents

- The project folder is `/dunner` inside the container.
- Each step is a new container. Only files in the project folder move from one step to the next.
- Flags for Dunner go before the task name. After the name, words belong to the task. The exceptions are `--dry-run`, `--verbose`, `--async` and `--force-pull`. To give one of these to the task, put `--` first. Any other `--` is passed to your tool.
- Tools cannot read piped input. Give them a file.

Machine-readable docs: [llms.txt](llms.txt) and [llms-full.txt](llms-full.txt).
