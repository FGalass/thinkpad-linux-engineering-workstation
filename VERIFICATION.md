# Reproducibility and verification

## A. Capture and review

On the ThinkPad, review the script and run:

```bash
bash collect-baseline.sh
```

It prints a deliberately narrow set of local checks to standard output. Missing packages and unavailable checks are marked instead of interpreted as successful. The script does not export dotfiles, read authentication stores, list network state, change the machine or send data anywhere.

Compare the output to the README baseline. Confirm display and storage details separately if needed. Review all text before posting it publicly.

## B. Selected configuration

See [the dotfiles policy](DOTFILES.md). Capture only the Niri workspace declarations and approved foot theme sections first. Redact personal paths and service endpoints. Keep proposed fragments separate from validated exports.

## C. Acceptance checklist

| Check | Historical result | Fresh verification |
| --- | --- | --- |
| Fedora release | Fedora 45 reported | Pending |
| CPU/RAM | 7840U / 16 GB reported | Pending |
| Niri config validation | Pass | Pending |
| Nine named workspaces | Observed | Pending |
| Terminal/browser launch | Observed | Pending |
| SELinux / firewalld | Enforcing / active | Pending |
| Podman / Codex version | Recorded | Pending |
| Local AI inference | Not independently recorded | Pending |
| Fingerprint enrollment | User confirmed success | Pending |
| Battery / performance | No benchmark | Pending |

## D. Rollback principle

Keep the previous known-good local configuration available before attempting a change. This repository does not provide an unattended installer or a command that overwrites the live desktop.
