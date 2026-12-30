# ThinkPad Linux Engineering Workstation

A documented Fedora engineering workstation built on a Lenovo ThinkPad T14 Gen 4 AMD for Linux administration, infrastructure operations, NOC workflows and defensive security learning.

The objective is not to invent a new desktop environment. It is to build a maintainable daily driver, validate configuration changes, record troubleshooting outcomes and make the environment reproducible without leaking workstation or organization-specific data.

## Project status

**Phase 1 — documented baseline (December 2026).** The baseline is reconstructed from previously recorded workstation checks and user-confirmed outcomes. This repository is not a raw export of the live machine. Exact dotfiles, display details, package inventory and performance measurements are pending fresh verification.

| Component | Recorded baseline | Evidence |
| --- | --- | --- |
| Platform | ThinkPad T14 Gen 4 AMD | Reported device model |
| CPU / graphics | Ryzen 7 PRO 7840U / Radeon 780M | Recorded hardware identification |
| Memory / storage | 16 GB RAM / 512 GB SSD | Reported configuration |
| OS / desktop | Fedora Workstation 45 / Niri | Recorded environment |
| Terminal / browser | foot / Firefox | Observed running |
| Workflow | Nine named workspaces | Niri validation and workspace check |
| Containers | Podman 6.2.1 | Recorded version |
| Security baseline | SELinux Enforcing; firewalld active | Recorded system checks |
| Power profile | TuneD / tuned-ppd; throughput-performance | Recorded system checks |
| Local AI | Alpaca + Ollama; Qwen ~4B reported | Runtime and model tag need recheck |
| CLI assistant | Codex CLI 0.179.0 | Recorded version |
| Biometrics | Fingerprint enrollment succeeded | User confirmed; current status not rechecked |

All version numbers and status values above are historical snapshots rather than guarantees about the current machine.

## Workspace architecture

```text
ThinkPad T14 Gen 4 AMD
└── Fedora Workstation
    ├── Wayland / Niri + Kuro Black Ops styling
    │   ├── 1-web      ├── 2-linux    ├── 3-net
    │   ├── 4-dev      ├── 5-sec      ├── 6-vm
    │   ├── 7-study    ├── 8-home     └── 9-ai
    ├── foot + Firefox
    ├── Podman / infrastructure tooling
    ├── SELinux + firewalld
    └── Local AI (Alpaca / Ollama)
```

Workspace names express intended separation of activities; they are not security isolation boundaries.

## Documentation

- [Hardware and baseline evidence](HARDWARE.md)
- [Build and workflow notes](WORKFLOW.md)
- [Troubleshooting log](TROUBLESHOOTING.md)
- [Security and operating practices](SECURITY.md)
- [Reproducibility and verification](VERIFICATION.md)
- [Dotfiles collection policy](DOTFILES.md)
- [Benchmark plan](BENCHMARKS.md)

## Recheck the baseline

From a clone on the ThinkPad, inspect and run the read-only inventory script:

```bash
bash collect-baseline.sh
```

The script prints a limited set of local status/version checks. It does not install packages, change configuration, require sudo, collect secrets or upload results. Review the output before sharing it.

## Roadmap

- [ ] Collect fresh, sanitized inventory from the ThinkPad.
- [ ] Export and validate selected Niri and foot configuration fragments.
- [ ] Document the application inventory and actual keyboard bindings.
- [ ] Record repeatable battery, memory and container performance checks.
- [ ] Extend the defensive-security workbench with purpose-built labs and explicitly verified controls.

## Related portfolio

[Infrastructure and Blue Team case studies](https://github.com/FGalass/fran-infra-blue-team)

No employer infrastructure, credentials, private addressing, serial numbers, biometric templates or internal incident records are included here.
