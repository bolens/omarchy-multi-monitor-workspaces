# Contributing

[Documentation](DOCUMENTATION.md)

Keep changes focused, deterministic, and compatible with Omarchy Shell.

For behavior or architecture changes, review the relevant contract in
[ARCHITECTURE.md](ARCHITECTURE.md) and update affected tests. Before opening a
pull request, run the applicable validation from [TESTING.md](TESTING.md). Use an issue first for substantial interface,
persistence, security, or compatibility changes.

```sh
git clone https://github.com/bolens/omarchy-multi-monitor-workspaces.git
cd omarchy-multi-monitor-workspaces
npm test
npm run hooks:install
```

`npm test` runs the full CI gate in an isolated headless container (rootless
Podman or Docker). The pre-commit hook validates the staged release payload and
runs the portable suite; set `PLUGIN_PREPUSH_HEADLESS=1` to run the full gate
before each push. Session, live IPC and stress checks remain explicit.

Pull requests should explain the problem, chosen behavior, user-visible impact,
and exact validation performed. Update `CHANGELOG.md` and documentation for
user-facing changes. Include visual evidence for layout changes. Never include
secrets, private paths, personal monitor names, or unrelated logs.

By contributing, you agree that your contribution is licensed under the MIT
license in [LICENSE](LICENSE) while existing upstream notices remain intact.

## Reproducible tools

See the [development environment guide](docs/development-environments.md) for devenv and local Docker, Podman, or Apple container validation.

## Devcontainer

See [the devcontainer guide](.devcontainer/README.md) for the repository toolchain,
setup, checks and platform limits.
