# Desktop build and workflow

## Recorded configuration

Fedora is the workstation OS; Niri is the selected Wayland compositor after exploring other environments. The dark minimal desktop treatment is referred to as **Kuro Black Ops**. The exact theme files have not been exported to this repository.

The Niri configuration was validated successfully and the following named workspaces were observed:

| Workspace | Intended use |
| --- | --- |
| 1-web | Browser and general web work |
| 2-linux | Administration and terminals |
| 3-net | Network operations |
| 4-dev | Development and CLI tooling |
| 5-sec | Defensive security analysis |
| 6-vm | Virtualization and container work |
| 7-study | Study, documentation and labs |
| 8-home | Personal tasks |
| 9-ai | AI-assisted/local inference workflows |

foot, Firefox and Alpaca (Flatpak application ID `com.jeffser.Alpaca`) were observed running. Codex CLI 0.179.0 and Podman 6.2.1 were recorded.

## Change-control procedure (reproducibility target)

1. Save a private copy of the current configuration.
2. Make a small, scoped change.
3. Validate the compositor configuration using `niri validate` before relying on it.
4. Confirm workspace navigation, terminal launch, application routing and keyboard accessibility.
5. Record the result (pass/fail, date, impact) and retain a rollback path.

The original installed package list, exact keyboard shortcuts and window rules are not yet available. This repository intentionally avoids presenting reconstructed configuration as a verified export.

## Local AI workflow

Alpaca and an Ollama runtime were set up, with a small Qwen-class model reported during the build. A local service connection issue was also observed. Exact model tag, runtime ownership and current endpoint behavior require verification. Do not enable a network listener or publish inference logs just for documentation.

A successful local inference test, model version and memory observations are future verification tasks; no throughput claims have been made.
