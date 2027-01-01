# Install Dunner: instructions for AI agents

You were asked to install Dunner and use it in a project. Follow these steps in order.
Dunner runs tools in containers, so they are not installed on the user's computer.

Ask the user before you install any software. Never use `sudo` without their yes.

## 1. Check what is already there

```sh
dunner version || ~/.local/bin/dunner version
uname -sm                  # macOS or Linux. On Windows, work inside WSL 2.
docker version             # must show a Server section
```

If Docker is missing or not running, stop. Ask the user to install or start Docker Desktop, OrbStack or Docker Engine.

If it prints `3.0.0` or newer, go to step 3. If you find an older Dunner, tell the user before you replace it.

## 2. Install Dunner

Try the installer first. It downloads a release, checks its checksum and installs to `~/.local/bin`.

```sh
curl -fsSL https://raw.githubusercontent.com/leopardslab/dunner/master/install.sh | sh
```

If it works, go to step 3. If it says no download was found, build from source (step 2b).

### 2b. Build from source

Tell the user: this installs the Blood compiler into `~/.blood`, and takes a few minutes. Wait for their yes.

You need `git`. On macOS also the Command Line Tools. On Linux also `clang` 16+ and `lld`.

Install Blood. Skip this line if `~/.blood/bin/blood` already exists.

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
```

Then build Dunner in a temporary folder, not in the user's project:

```sh
export PATH="$HOME/.blood/bin:$PATH"
tmp=$(mktemp -d) &&
git clone --depth 1 https://github.com/leopardslab/dunner.git "$tmp/src" &&
(cd "$tmp/src" &&
  BLOOD_TOOLCHAIN_AUTO=1 blood build dunnercli.main --release -o dunner &&
  mkdir -p ~/.local/bin && mv dunner ~/.local/bin/) &&
rm -rf "$tmp"
```

## 3. Check the setup

```sh
~/.local/bin/dunner doctor
```

Every line should start with `ok` or `note`. If `dunner` is not on the `PATH`, keep using the full path, and tell the user how to add `~/.local/bin`.

## 4. Use it in the project

Go to the user's project folder. If `dunner` is not on the `PATH`, type `~/.local/bin/dunner` where you see `dunner`.

1. Save the rules for later sessions. Skip this if the file already has "Running tools with Dunner". For Claude Code, write to `CLAUDE.md` instead.

   ```sh
   dunner guide >> AGENTS.md
   ```

2. See what exists: `dunner recipes`, and `dunner tasks` if there is a `.dunner.yaml`.
3. Add only the tasks this project needs. Look at its files first. Examples: `package.json` means `node`, a `Dockerfile` means `hadolint`.
   The `node` recipe only installs packages. For tests, add your own task:
   `dunner add test --image node:24-alpine -- npm test`

   ```sh
   dunner add <recipe>
   dunner validate
   dunner do <task> --dry-run
   ```

4. Show the user the dry run. Then run the task.

## 5. Tell the user

- What you installed, and where.
- Which tasks you added, and the command to run each one.
- That `.dunner.yaml` should be committed.

To remove Dunner: delete `~/.local/bin/dunner` (and `~/.blood` if you installed Blood for this).
