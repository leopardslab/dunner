# Security

A container limits what a tool can reach. It is **not** a perfect sandbox.

## Read this first

A `.dunner.yaml` file is code. A task file from a stranger can mount your folders, send data out, or delete project files. Read it, or run `--dry-run`, before you run it.

## What a task can reach

| Thing | Default |
| --- | --- |
| Your project folder | Read and write |
| Other folders on your computer | No access, unless the file lists them under `mounts` |
| Your shell variables | Not passed, unless the file asks by name |
| Network | On. Off with `network: false`. With network on, a task can reach services on your computer at `host.docker.internal`. |
| Ports | Closed. Published ports listen only on your computer (`127.0.0.1`). |

## What Dunner does for you

- Runs the container as your user, not as root.
- Sets `no-new-privileges`, so a program cannot gain more rights inside the container.
- Passes variables from your computer to the container by name, so their values are not visible in the process list.
- Shows `$NAME` instead of the value in `--dry-run`.
- Never adds `--privileged` and never mounts the Docker socket by itself.
- Refuses to mount `/` or your home folder as the project.
- Ships recipes inside the program. Nothing is downloaded and run when you add one.

## What Dunner does not do

- It does not stop a task file from mounting a sensitive folder. It only shows it in `--dry-run`.
- It does not check that an image is safe. Use images from publishers you trust.
- A value printed by your own command appears in the output.
- A version tag such as `node:24-alpine` can change over time. To freeze it, use a digest: `image: node@sha256:...`.
- Variables named like `PATH`, `HOME` or `DOCKER_*` are passed on the command line, so they can be seen in the process list.

## The language

Dunner is written in [Blood](https://blood-lang.org/), which calls itself early pre-alpha. Dunner does not use Blood's cryptography or TLS packages.

## Report a problem

Open an issue at [github.com/leopardslab/dunner](https://github.com/leopardslab/dunner/issues). For a security hole, use the private "Report a vulnerability" button on the Security tab, if it is there, or contact a maintainer directly.
