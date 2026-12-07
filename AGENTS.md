# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs the K9s CLI and seeds its configuration. On Linux, `k9s-k8smgt.package` downloads the RPM from `pkg.name` and installs it with `pkg.installed`. `k9s-k8smgt.config` writes `config.yaml` and the skin files to `/etc/skel/.config/k9s`. On Windows, `k9s-k8smgt.package` downloads the zip from `pkg.name`, extracts it to `C:\Program Files\K9S`, and adds that directory to the system PATH. `k9s-k8smgt.config` writes the K9s config and skins to `C:\Users\Default\AppData\Local\k9s` and to each user in `config.initial_users`. The states are `k9s-k8smgt`, `k9s-k8smgt.package`, `k9s-k8smgt.config`, and the `.clean` state of each. The `lin_*` and `win_*` states pick the OS by `grains.kernel`. Pillar keys are `pkg:name` and `config:skins` (a map of skin name to URL), and `config:initial_users` on Windows, all under `k9s-k8smgt:lookup` or `k9s-k8smgt`. CI renders the `k9s-k8smgt` state on AlmaLinux 8 and 9 and on `windows-2019`, `windows-2022`, and `windows-2025`.

### Formula-specific files

- `k9s-k8smgt/files/config.yaml`: the K9s `config.yaml` that both OS paths deploy.
- `k9s-k8smgt/files/skins/.gitkeep`: the skins directory that `win_file.sls` copies with `file.recurse`. The skin files themselves come from the URLs in `config:skins`.
- `README.Pillar.md`: documents the pillar keys.
- `tests/pillar/test-k9s-k8smgt/`: the only test pillar. Both `test.yml` jobs use it.

### Deviations from the salt-formula profile

- `parameters/` holds only `defaults.yaml` and `os_family/Windows.yaml`. `Windows.yaml` sets `config:initial_users` to `[Administrator]`.
- The states hardcode paths (`/etc/skel/.config/k9s`, `C:\Program Files\K9S`, `C:\Users\Default`) and the staging file `/tmp/k9s_linux_amd64.rpm` instead of reading them from `mapdata`.
