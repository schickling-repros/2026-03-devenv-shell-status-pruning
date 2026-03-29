# devenv: cached shell-entry task does not prune dependency status

This reproduces a shell-entry scheduling limitation in `devenv`: a cached shell-entry task still pays the cost of dependency `status` checks first.

## Reproduction

```bash
rm -f .devenv-repro.log
devenv shell --no-tui true
cat .devenv-repro.log
```

## Expected

Because `shell:setup` has a successful `status`, `devenv` should treat it as cached and skip its dependency subtree.

Expected log:

```text
setup-status
```

The command should complete without paying the 2 second `sleep` in `slow:dep`.

## Actual

`devenv` runs `slow:dep` first, pays its `status` cost, and only then checks `shell:setup`.

Observed log:

```text
dep-status
setup-status
```

On my machine, the shell-entry task phase includes the `slow:dep` sleep even though `shell:setup` is cached.

## Versions

- `devenv`: `2.0.6+55d2bb4`
- OS: macOS (aarch64-darwin)

## Related Issue

https://github.com/cachix/devenv/issues/2681
