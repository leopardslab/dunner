# Decisions

Short records of why things are as they are.

## Rewrite in Blood

The project owner chose it. Blood compiles to one native program and makes side effects visible in function types, which keeps the domain pure.

**Cost:** Blood is early pre-alpha and changes fast. The compiler version is pinned in `workspace.blood`. Its install does not support native Windows.

## Call the docker command, not the Docker API

Private registries, remote engines and credentials then work as they already do. Podman needs no extra code.

## Recipes are built in

2.x downloaded recipes and could run a command from them on your computer. Built-in recipes work offline and can be reviewed in this repository.

## Do not add a package manager

Dunner runs tools in containers. Tools such as mise or devbox install them on the computer. That is a different job.

## Edit the task file as text

`dunner add` inserts lines instead of writing the whole file again. Your comments and layout stay.

## Flags stop at the task name

`dunner do ffmpeg -i in.mp4 out.gif` should work without `--`.
