# Notes for coding agents working on Dunner

**Asked to install or use Dunner in a project?** Do not read on. Follow [INSTALL_FOR_AGENTS.md](INSTALL_FOR_AGENTS.md).

This is a Blood workspace (compiler version pinned in `workspace.blood`). Run `blood guide` before you write Blood.

```sh
blood check
blood test                       # no Docker needed
blood lint
blood build dunnercli.main --release -o dunner
blood run sitegen.main           # rebuild docs/ after editing site/
```

- Dependency direction: `pkg/dunner` (pure) <- `app` <- `adapters` <- `apps/dunnercli`.
- Do not edit `docs/` by hand. Edit `site/` and rebuild.
- In Blood strings, `$name` interpolates. Write `$$` for a dollar sign.
- Keep text for users short and plain.

Using Dunner in another project? Run `dunner guide`.
