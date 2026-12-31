# Task file

Dunner reads `.dunner.yaml`. If it is not in the current folder, Dunner looks in the parent folders.

## A full example

```yaml
envs:                          # for every task
  - APP_ENV=dev

tasks:
  test:
    description: Run the tests
    steps:
      - name: unit
        image: node:24-alpine
        commands:
          - ["npm", "ci"]
          - ["npm", "test"]

  deploy:
    envs:
      - AWS_ACCESS_KEY_ID=`$AWS_KEY`
    steps:
      - follow: test
      - image: amazon/aws-cli:2.22.0
        command: ["aws", "s3", "sync", "dist", "s3://$1"]
```

Run it with `dunner do deploy my-bucket`.

## Top level

| Key | What it is |
| --- | --- |
| `tasks` | Your tasks, by name |
| `envs` | Variables for every task, as `KEY=VALUE` |
| `mounts` | Folders for every task |
| `x-...` | Ignored. Use it to hold YAML anchors. |

## Task

| Key | What it is |
| --- | --- |
| `steps` | Required. They run in order. A failed step stops the task. |
| `description` | Shown by `dunner tasks` |
| `envs`, `mounts` | For every step of this task |

A task name cannot contain spaces or start with `-`.

## Step

A step either runs a container, or follows another task.

| Key | What it is |
| --- | --- |
| `image` | The container image |
| `command` | One command, as a list: `["npm", "test"]` |
| `commands` | Several commands. They share one container. |
| `run` | A shell script. The image must have `sh`. |
| `dir` | Working folder. A relative path starts at your project. |
| `envs` | Variables, as `KEY=VALUE` |
| `mounts` | Extra folders |
| `ports` | `"3000"`, `"8080:3000"` or `"0.0.0.0:8080:3000"` |
| `network` | `false` turns the network off |
| `user` | `root`, a user id, or `uid:gid`. Default: you. |
| `name` | A label shown while running |

Use only one of `command`, `commands` or `run`.

Every image must have `cat`. Dunner uses it to keep the container open while your commands run.

Tools cannot read piped input (`echo x | dunner do ...`). Give them a file.

The image's own entry point is not used. The first word of your command is the program that starts.

## Follow

```yaml
- follow: build
  args: ["prod"]
  envs: ["MODE=release"]
```

`args` become `$1`, `$2` in the followed task. `envs` and `mounts` on this step win over the values in the followed task. They apply to that task only, not to tasks it follows in turn.

## Arguments

In `command` and `commands`:

- `$1`, `$2` are replaced by the first and second argument.
- A word that is exactly `$@` becomes all arguments.

In `run`, they are normal shell variables. Dunner does not edit your script.

```yaml
- image: alpine:3.20
  run: |
    echo "Hello $1"
    ls "$@"
```

Prefer `run` over `["sh", "-c", "... $1"]`. With the second form, an argument is pasted into the script and can run as code.

## Variables from your computer

Write `` `$NAME` `` with backticks. Dunner reads `NAME` from the `.env` file, then from your shell. The `.env` file wins.

```yaml
envs:
  - API_TOKEN=`$API_TOKEN`
```

This works in `envs`, `mounts`, `ports`, `dir` and `user`. If the variable is missing or empty, Dunner stops and tells you.

Your other shell variables are **not** passed into the container.

If the same key is set in several places, the closest one wins: step, then `follow` step, then task, then file.

## Mounts

```yaml
mounts:
  - ./data:/data        # read-only
  - ~/.npm:/tmp/.npm:w  # can write
```

The left side is a path on your computer. It must exist. The right side is a path in the container.

Your project folder is always mounted at `/dunner`, and tasks can write to it.
