# Moving from 2.x

Version 3.0 is a full rewrite from Go to Blood. **Your `.dunner.yaml` should work as it is.** Check it:

```sh
dunner validate
```

## Stricter checks

These were ignored or half-working before. Now they are errors:

- Unknown or misspelled keys
- Tasks that follow each other in a circle
- A missing `$1` argument in a followed task

A failed followed task now stops the run.

## Changed

| 2.x | 3.0 |
| --- | --- |
| Talked to the Docker API | Calls the `docker` command, so it must be installed |
| Ran as your user id | Runs as your user id and group id |
| `HOME` unset for normal users | `HOME=/tmp` |
| `init <recipe>` downloaded from the cookbook | Recipes are built in |
| Recipe `preInstallCmd` ran on your computer | Removed |
| `settings.yaml` and `DUNNER_*` settings | Removed, except `DUNNER_ENGINE` |
| Env value could not contain `=` | It can |
| Flags anywhere | Flags go before the task name (see [Commands](cli.md)) |

## New

`add`, `recipes`, `doctor`, `guide`, `--json`, `run:`, `$@`, `ports`, `network`, task descriptions, and Podman support through `DUNNER_ENGINE`.

## Not carried over

The Homebrew, Snap, deb and rpm packages are not built for 3.0 yet. The [GoCD plugin](https://github.com/leopardslab/dunner-gocd-plugin) has not been tested with 3.0.

The old Go code stays in the Git history.
