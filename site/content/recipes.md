# Recipes

A recipe is a ready-made task. It is built into Dunner. Adding one needs no download and runs nothing.

```sh
dunner recipes              # list them
dunner add ffmpeg           # add one to .dunner.yaml
dunner add node --name deps # add one under another name
```

After you add a recipe, it is a normal task in your file. You can change it.

## Languages and packages

| Recipe | What it does | Run it like this |
| --- | --- | --- |
| `node` | Install npm packages | `dunner do node` |
| `node-dev` | Start the npm dev server on port 3000 | `dunner do node-dev` |
| `bun` | Install packages with Bun | `dunner do bun` |
| `python` | Run a Python script | `dunner do python main.py` |
| `pytest` | Install requirements and run tests | `dunner do pytest` |
| `go-test` | Run Go tests | `dunner do go-test` |
| `rust-test` | Run Rust tests | `dunner do rust-test` |
| `maven` | Build a Java project | `dunner do maven` |
| `ruby` | Run a Ruby script | `dunner do ruby main.rb` |
| `php` | Run a PHP script | `dunner do php index.php` |

## Code checks

| Recipe | What it does | Run it like this |
| --- | --- | --- |
| `prettier` | Format files with Prettier | `dunner do prettier` |
| `shellcheck` | Find mistakes in shell scripts (no network) | `dunner do shellcheck run.sh` |
| `hadolint` | Check a Dockerfile (no network) | `dunner do hadolint Dockerfile` |
| `gitleaks` | Look for leaked passwords and keys (no network) | `dunner do gitleaks` |
| `terraform-fmt` | Format Terraform files (no network) | `dunner do terraform-fmt` |

## Files and media

| Recipe | What it does | Run it like this |
| --- | --- | --- |
| `ffmpeg` | Convert audio and video (no network) | `dunner do ffmpeg -i in.mp4 out.gif` |
| `imagemagick` | Resize and convert images (no network) | `dunner do imagemagick in.png -resize 50% out.png` |
| `pandoc` | Convert documents (no network) | `dunner do pandoc README.md -o readme.html` |
| `mermaid` | Draw a diagram from text (no network) | `dunner do mermaid flow.mmd flow.svg` |
| `yq` | Read values from YAML files (no network) | `dunner do yq .name app.yaml` |

"No network" means the container cannot reach the internet or your local network.

## Good to know

- Downloaded packages are not cached between runs, unless the tool writes them into your project folder (`node_modules` does).
- `gitleaks` scans every file in the folder, including downloaded packages. It can report test keys from them.
- Recipes pin an image version. To upgrade, edit the `image` line.

## No recipe for your tool?

Add your own with any public image:

```sh
dunner add lint --image node:24-alpine -- npx --yes eslint@9 .
dunner do lint
```
