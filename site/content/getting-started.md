# Getting started

Dunner runs tools inside containers. You do not install the tools. You only need Docker and Dunner.

## Before you start

Install one container engine and start it:

- [Docker Desktop](https://www.docker.com/products/docker-desktop/), [OrbStack](https://orbstack.dev/) (macOS), or Docker Engine (Linux)
- [Podman](https://podman.io/) also works in principle. It is not tested yet. See [Podman](#podman).

Dunner runs on macOS and Linux. On Windows, use WSL 2. There is no native Windows build.

## Install

Version 3.0 has no published release yet. Build it from source. It takes a few minutes.

You also need:

- **macOS:** the Command Line Tools (`xcode-select --install`)
- **Linux:** `git`, `clang` 16 or newer, and `lld`

On Linux, the built program needs glibc 2.34 or newer (for example Ubuntu 22.04 or Debian 12). It does not run on Alpine. Release files will be for Linux (x86_64, arm64) and Apple silicon Macs. Intel Macs are not supported by the Blood compiler.

```sh
# 1. Install the Blood compiler
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"

# 2. Build Dunner
git clone https://github.com/leopardslab/dunner.git
cd dunner
BLOOD_TOOLCHAIN_AUTO=1 blood build dunnercli.main --release -o dunner

# 3. Put it on your PATH
mkdir -p ~/.local/bin
mv dunner ~/.local/bin/
```

`BLOOD_TOOLCHAIN_AUTO=1` lets Blood download the exact compiler version this project needs.

If your shell says `dunner: command not found`, add `~/.local/bin` to your `PATH`.

After the first release, this one line will also work:

```sh
curl -fsSL https://raw.githubusercontent.com/leopardslab/dunner/master/install.sh | sh
```

## Check your setup

```sh
dunner doctor
```

Every line should start with `ok`. A `note` line is information, not an error.

## Your first task

Go to your project folder. Then add a task:

```sh
dunner add python
```

This creates `.dunner.yaml`:

```yaml
# Run a task with:  dunner do <task>
tasks:
  python:
    description: "Run a Python script: dunner do python main.py"
    steps:
    - image: "python:3.13-slim"
      command: ["python", "$@"]
```

Now run a script. You do not need Python on your computer.

```sh
echo 'print("hello from a container")' > hello.py
dunner do python hello.py
```

The first run downloads the image. Later runs start fast.

## See what will run

Add `--dry-run`. Dunner prints the exact commands and runs nothing.

```sh
dunner do python hello.py --dry-run
```

## Next

- [Recipes](recipes.md): more ready-made tasks
- [Task file](task-file.md): write your own tasks
- [Security](security.md): what a task can reach

## Podman

Set one variable and Dunner calls `podman` instead of `docker`:

```sh
export DUNNER_ENGINE=podman
```
