# Troubleshooting

Start with:

```sh
dunner doctor
```

## 'docker' is installed but not running

Start Docker Desktop, OrbStack, or the Docker service. On Linux you may need to add your user to the `docker` group.

## Permission denied inside the container

The task runs as your user. Some tools need root, for example `apk add` or `apt-get`. Add `user: root` to the step. Files it creates in your project may then belong to root.

## exec: not found

The program is not in the image, or not on its `PATH`. Check the image documentation. You can also write the full path.

## The task cannot reach the internet

The step has `network: false`. Remove that line if the tool needs the network.

## I cannot open my dev server

Publish the port, and make the server listen on `0.0.0.0` inside the container:

```yaml
- image: node:24-alpine
  command: ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
  ports: ["3000"]
```

## My files disappeared after the task

Only files in the project folder (`/dunner`) are kept. Everything else is removed with the container.

## Every run downloads packages again

Keep the cache in your project, or mount a cache folder that already exists:

```yaml
mounts:
  - ~/.cache/pip:/tmp/.cache/pip:w
```

## unknown flag

Flags for your tool go after the task name: `dunner do mytask --my-flag`.
