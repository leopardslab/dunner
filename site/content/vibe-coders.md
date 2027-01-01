# For vibe coders

You build by asking an AI agent. The agent often wants to install things on your computer.
Dunner gives it another way: run the tool in a container, and keep your computer clean.

You need Docker Desktop (or OrbStack) and Dunner. See [Getting started](getting-started.md).

## Paste this into your agent

```text
This project uses Dunner to run tools. Run "dunner guide" and follow it.
Save those instructions in AGENTS.md (or CLAUDE.md).
Do not install tools on my computer. Add a Dunner task instead.
```

## Check before you deploy

```sh
dunner add ship-check
dunner do ship-check
```

It runs three checks and stops at the first one that fails:

| Check | Looks for |
| --- | --- |
| `gitleaks` | Passwords and API keys in your files, including `.env` and downloaded packages |
| `deps-check` | Packages with known security holes |
| `semgrep` | Risky code, such as running user input in a shell |

A failure is a list of things to look at. Give the output to your agent and ask it to explain.

A pass does not prove your app is secure. These tools do not check your database access rules or your login logic.

## Start a database

```sh
dunner add postgres
dunner do postgres        # keep this terminal open
```

Your app connects to `postgres://postgres:postgres@localhost:5432/postgres`.
Press Ctrl+C to stop. **The data is then deleted.** Use it for development only. `redis` works the same way, on port 6379.

## Take a picture of your app

Start your app, then:

```sh
dunner add screenshot
dunner do screenshot http://host.docker.internal:3000 page.png
```

Inside a container, `host.docker.internal` means your computer. `localhost` means the container itself.
On Linux, your app must listen on `0.0.0.0`, not only on `127.0.0.1`.

The first run downloads a large image (about 2.5 GB).

## Know the limit

Dunner isolates the tools you run through it. It does not isolate your AI agent, which can still run commands on your computer.
For that, use your agent's sandbox. The two work well together.
