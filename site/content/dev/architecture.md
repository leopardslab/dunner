# Architecture

Dunner follows Domain-Driven Design. The rules of task files are kept apart from Docker, YAML and the terminal.

## Layers

```text
apps/dunnercli        reads the command line, wires everything together
      |
pkg/dunner/adapters   real YAML, files and Docker
      |
pkg/dunner/app        use cases, and the ports they need
      |
pkg/dunner            the domain: no files, no processes, no network
```

A layer can use the layers below it, never above. Each layer is its own Blood package, so the compiler enforces this.

## Domain words

| Word | Meaning |
| --- | --- |
| Task file | Everything in one `.dunner.yaml` |
| Task | A named list of steps |
| Step | Run a container, or follow another task |
| Problem | A mistake in a task file, with its location |
| Host | What planning may know about your computer |
| Plan | The exact containers to run, fully resolved |
| Recipe | A ready-made task |

## How a run works

1. `dunner.app.find_task_file` finds the file.
2. The `Format` port turns YAML into a `TaskFile`.
3. `dunner.validate` returns every problem.
4. `dunner.plan` applies `follow`, arguments, variables and mounts. It is a pure function.
5. `dunner.app.run` gives each planned step to the `Engine` port.

`--dry-run` stops after step 4 and prints what the Docker adapter would run.

## Ports

Ports are Blood services. Adapters are layers that implement them.

| Port | Real adapter | In tests |
| --- | --- | --- |
| `Files` | `HostFiles` | `HostFiles` on an in-memory disk |
| `Format` | `YamlFormat` | `YamlFormat` |
| `Engine` | `DockerEngine` | `FakeEngine` |
| `Progress` | `ConsoleProgress` | `SilentProgress` |

## The Docker adapter

Each step gets one container, started with `docker run -i --rm --init --entrypoint cat`. It waits on an input pipe. Each command runs in it with `docker exec`. If Dunner dies, the pipe closes and the container removes itself.
