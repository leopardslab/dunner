---
name: dunner
description: Run tools (ffmpeg, linters, security scans, Postgres, screenshots) in containers with Dunner instead of installing them on the user's computer. Use when a tool is missing, before installing anything with brew, apt, npm -g or pip, or before a deploy.
---

# Dunner

Dunner runs tools in containers. Do not install tools on the host. Add a Dunner task instead.

First check that it works: `dunner doctor`. If `dunner` is not found, ask the user before installing it.
Install steps: https://github.com/leopardslab/dunner/blob/master/INSTALL_FOR_AGENTS.md

Then run `dunner guide` and follow it. Use that output as the source of truth, because it matches the installed version.

Short version:

```sh
dunner tasks --json            # tasks that exist
dunner recipes --json          # ready-made tasks
dunner add <recipe>            # add one
dunner do <task> --dry-run     # show the user what will run
dunner do <task>               # run it
```

Before a deploy: `dunner add ship-check` once, then `dunner do ship-check`.

Do not mount the home folder, `~/.ssh`, cloud credentials or the Docker socket unless the user asks.
