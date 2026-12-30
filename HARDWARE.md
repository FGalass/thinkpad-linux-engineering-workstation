# Hardware and baseline evidence

## Recorded device

| Item | Value |
| --- | --- |
| System | Lenovo ThinkPad T14 Gen 4 AMD |
| Processor | AMD Ryzen 7 PRO 7840U |
| Integrated graphics | Radeon 780M |
| Installed RAM | 16 GB (reported); Linux previously showed about 14 GiB total |
| SSD | 512 GB (reported) |
| OS | Fedora Workstation 45 (recorded) |

The previous Linux snapshot also showed roughly 11 GiB available memory and 454 GiB free on the root filesystem. These are point-in-time readings, not benchmarks.

Display model/resolution and precise storage interface have not been independently revalidated for this repository. Hardware upgrades, eGPU compatibility and expanded memory are not included as installed capabilities.

## Verification targets

```bash
lscpu | grep -E '^Model name:'
free -h
df -h --output=size,used,avail,pcent /
cat /etc/os-release
```

The commands are local checks, not statements of the current results. The CPU and RAM records will be refreshed with the read-only inventory script. Do not publish unfiltered device dumps, DMI identifiers or firmware serial numbers.

## Design constraints

- Daily-driver reliability takes precedence over experimentation.
- Integrated graphics and a 16 GB memory budget influence concurrent workloads.
- Heavy virtualization and lab services can be offloaded to dedicated infrastructure rather than assumed to run locally.
- Keep recovery and baseline validation available before significant configuration changes.
