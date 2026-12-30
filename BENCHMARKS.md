# Benchmark plan

No synthetic benchmark or performance result is claimed in this repository yet. The baseline memory and free-disk observations in the documentation are snapshots, not workload measurements.

## Proposed test matrix

| Test | Metric | Control conditions |
| --- | --- | --- |
| Idle workstation | Available RAM and power state | Same boot state, applications and elapsed idle interval |
| NOC workflow | Responsiveness and RAM use | Fixed set of browser windows and terminals |
| Container task | Time and resource use | Same container image, workload and version |
| Local model | Time to first token and tokens/s | Same model tag, quantization and prompt |
| Battery profile | Observed battery drain | Same brightness, wireless state and workload |

Record date, Fedora/kernel version, AC/battery state, active power profile and workload conditions. Compare at least three runs where practicable and distinguish estimates from measurements. Do not publish sensitive prompts, device identifiers or employer data.
