# Security and operational hygiene

## Observed baseline (December 2026)

- SELinux reported `Enforcing`.
- firewalld reported `active`.
- Fingerprint enrollment was reported successful after troubleshooting.

These are baseline signals, not a complete hardening audit or certification. No firewall rule inventory, encryption status, Secure Boot status, patch compliance, network exposure or formal vulnerability assessment has been verified for this repository.

## Read-only checks

```bash
getenforce
systemctl is-active firewalld
systemctl is-active tuned
systemctl is-active tuned-ppd
```

A historical power profile of `throughput-performance` was observed. It is not automatically recommended for battery use or every workload; compare measured results before changing it.

## Publication policy

- Keep credentials, API tokens, Wi-Fi information, private IPs, personal paths, VPN configuration and employer data out of Git.
- Do not commit screenshots without inspecting visible notifications, account details and system information.
- Export only the selected configuration fragments required to explain a feature.
- Review the complete diff before every public commit.
- Never treat named workspaces as security isolation; use appropriately isolated containers/VMs for lab workloads where required.

## Planned validation

Document current updates, encryption, recovery, firewall policy and access controls using non-sensitive evidence. No installation or modification is performed by the inventory script.
