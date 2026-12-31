# Commands

```text
dunner <command> [flags]
```

| Command | What it does | Other names |
| --- | --- | --- |
| `do <task> [args]` | Run a task | |
| `tasks` | List tasks | `list`, `ls` |
| `recipes` | List recipes | `list-recipes` |
| `add <recipe>` | Add a recipe to the task file | |
| `add <name> --image <image> -- <command>` | Add your own task | |
| `init [recipe]` | Create a new task file (default recipe: `node`) | `i` |
| `validate` | Check the task file | `v` |
| `doctor` | Check that the container engine works | |
| `guide` | Print instructions for AI agents | |
| `version` | Print the version | |
| `help` | Print help | |

## Flags for `do`

| Flag | What it does |
| --- | --- |
| `--dry-run` | Show the commands. Run nothing. |
| `--verbose`, `-v` | Show image download progress |
| `--async`, `-A` | Run all steps at the same time. Output appears when each step ends. |
| `--force-pull` | Download images again |

Use `--async` only when the steps do not depend on each other. It is for text output: binary output can be damaged.

After the task name, `--` keeps the next Dunner flag for the task. Any other `--` goes to the tool, so `dunner do rust-test -- --nocapture` works if the task passes `"$@"`.

## Flags for `add`

| Flag | What it does |
| --- | --- |
| `--name` | Name for an added recipe |
| `--image` | Image for your own task |
| `--port` | Publish a port. You can repeat it. |
| `--no-network` | Turn the network off |
| `--description` | Text shown by `dunner tasks` |

## Flags for all commands

| Flag | Default | What it does |
| --- | --- | --- |
| `--task-file`, `-t` | `.dunner.yaml` | Which task file to use |
| `--env-file`, `-e` | `.env` | File with variables |
| `--context`, `-C` | current folder | Folder mounted at `/dunner` |
| `--json` | | Output for programs: `tasks`, `recipes`, `validate`, `do --dry-run` |

The mounted folder is the one you run Dunner in, not the folder of the task file. Use `-C` to change it.

## Environment variables

| Variable | What it does |
| --- | --- |
| `DUNNER_ENGINE` | Container program. Default `docker`. |
| `UID`, `GID` | Override the user inside containers |
