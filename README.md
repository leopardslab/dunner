# Dunner

**Run any tool without installing it.**

Dunner runs your project's tools inside containers. You add a task once. After that, you, your team and your AI agent run it the same way. The only things on your computer are Docker and Dunner.

```sh
dunner add ffmpeg                        # add a ready-made task
dunner do ffmpeg -i in.mp4 out.gif       # run it. No ffmpeg install.
```

## Let your AI agent set it up

Open your project, and paste this into your agent:

```text
Install Dunner and use it in this project. Follow
https://github.com/leopardslab/dunner/blob/master/INSTALL_FOR_AGENTS.md
```

## Read the docs

**[leopardslab.github.io/dunner](https://leopardslab.github.io/dunner/)**

| You are | Start here |
| --- | --- |
| New to Dunner | [Getting started](https://leopardslab.github.io/dunner/getting-started.html) |
| A vibe coder | [For vibe coders](https://leopardslab.github.io/dunner/vibe-coders.html) |
| An AI coding agent, or using one | [For AI agents](https://leopardslab.github.io/dunner/agents.html) |
| Writing your own tasks | [Task file](https://leopardslab.github.io/dunner/task-file.html) |
| Worried about safety | [Security](https://leopardslab.github.io/dunner/security.html) |
| A developer of Dunner | [Developer guide](https://leopardslab.github.io/dunner/dev/index.html) |
| Coming from 2.x | [Moving from 2.x](https://leopardslab.github.io/dunner/migrating.html) |

If the website is not up yet, the same pages are in [site/content](site/content).

## Install

You need Docker (or Podman), on macOS, Linux or Windows with WSL 2.

Version 3.0 has no published release yet. Build it from source (on Linux you also need `git`, `clang` 16+ and `lld`; see [Getting started](site/content/getting-started.md)):

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"
git clone https://github.com/leopardslab/dunner.git && cd dunner
BLOOD_TOOLCHAIN_AUTO=1 blood build dunnercli.main --release -o dunner
mkdir -p ~/.local/bin && mv dunner ~/.local/bin/
```

## Use it

```sh
dunner doctor                  # is Docker ready?
dunner recipes                 # what can I add?
dunner add python              # add a task
dunner do python main.py       # run it
dunner do python main.py --dry-run   # see the exact command, run nothing
```

Your tasks live in `.dunner.yaml`. Commit it, and everyone gets the same tools.

```yaml
tasks:
  test:
    steps:
      - image: node:24-alpine
        commands:
          - ["npm", "ci"]
          - ["npm", "test"]
```

## For AI agents

Add Dunner's instructions to your project, so your agent uses tasks instead of installing tools:

```sh
dunner guide >> AGENTS.md
```

Or install the Dunner skill. In Claude Code:

```text
/plugin marketplace add leopardslab/dunner
/plugin install dunner@dunner
```

For other agents: `npx skills add leopardslab/dunner`.

## Good to know

- A task file is code. Read it, or use `--dry-run`, before you run one from someone else.
- Dunner 3.0 is new. It is written in [Blood](https://blood-lang.org/), which is still early pre-alpha.

## Contribute

See the [developer guide](https://leopardslab.github.io/dunner/dev/index.html) and open issues. MIT license.
