# Developer guide

## Set up

You need `git`. On macOS, install the Command Line Tools. On Linux, install `clang` 16 or newer and `lld`.

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"
git clone https://github.com/leopardslab/dunner.git
cd dunner
```

## Daily commands

| Command | What it does |
| --- | --- |
| `blood check` | Type check |
| `blood test` | Run all tests. They need no Docker. |
| `blood test -k follow` | Run tests whose name has "follow" |
| `blood lint` | Style and safety hints |
| `blood build dunnercli.main --release -o dunner` | Build the program |
| `blood run sitegen.main` | Rebuild this website |
| `blood guide` | The Blood language guide |

## Folders

```text
pkg/dunner/            domain: task model and rules (pure)
pkg/dunner/app/        use cases and ports
pkg/dunner/adapters/   YAML, .env, files, Docker
apps/dunnercli/        the command line program
tools/sitegen/         builds docs/ from site/
site/content/          documentation pages (edit these)
site/theme/            website layout and style
docs/                  generated website (do not edit by hand)
```

## Make a change

1. Write a test next to the code (`*_tests.blood`).
2. Change the code.
3. Run `blood check` and `blood test`.
4. If you changed behaviour, update the page in `site/content/` and run `blood run sitegen.main`.
5. Open a pull request.

### Add a recipe

1. Add it to `pkg/dunner/recipes.blood`. Pin the image version.
2. Run it for real once.
3. Add a row to `site/content/recipes.md`.

## Writing style

Use short sentences and common words. Put the answer first. Show a command when you can.

## Release

Push a tag such as `v3.0.0`. GitHub Actions builds the programs and creates the release.

## Read next

- [Architecture](architecture.md)
- [SDK](sdk.md)
- [Decisions](decisions.md)
