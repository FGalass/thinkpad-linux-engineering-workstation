# Troubleshooting log

This log distinguishes observed outcomes from unverified root causes and proposed follow-up checks. No unsupported remediation is attributed to the original workstation build.

## TS-001 — Niri configuration validation

- **Context:** transition to Niri and creation of task-oriented workspaces.
- **Action recorded:** configuration validation with `niri validate`.
- **Outcome:** validation succeeded; nine named workspaces were observed.
- **Follow-up:** export a sanitized version of the actual configuration and validate it again before tagging it reproducible.

## TS-002 — Terminal theme configuration

- **Context:** foot terminal customization for the dark desktop.
- **Symptom recorded:** color configuration errors.
- **Outcome:** corrected during setup.
- **Evidence gap:** exact failing lines, corrected values and original error text are unavailable here.
- **Follow-up:** capture the current sanitized foot color section; check terminal launch and readability after changes.

## TS-003 — Fingerprint enrollment authorization

- **Symptom:** `fprintd-enroll` returned `net.reactivated.Fprint.Error.PermissionDenied` / `Not Authorized`. Verification also initially reported `NoEnrolledPrints`.
- **Outcome:** the user later confirmed fingerprint authentication configuration was working.
- **Evidence gap:** the exact final authorization fix is not recorded in this repository.
- **Follow-up:** verify enrollment locally and retain a known-good password login. Never publish biometric data, enrolled-print identifiers, PAM dumps or authorization tokens.

## TS-004 — Local AI endpoint connectivity

- **Context:** Alpaca / Ollama integration.
- **Symptom recorded:** local service connection did not respond during troubleshooting.
- **Outcome:** runtime/model setup was reported; final endpoint health was not independently recorded.
- **Status:** verification pending.
- **Follow-up:** identify runtime ownership, verify local-only endpoint settings and perform a basic inference test. Do not expose the service to the network solely to fix connectivity.

## TS-005 — Installation media

- **Context:** Fedora installation.
- **Symptom recorded:** Ventoy installation media was initially ignored during boot.
- **Outcome:** Fedora was installed successfully.
- **Evidence gap:** the exact boot-media recovery procedure was not retained.
- **Follow-up:** record the exact successful process on a future reinstall rather than inventing it retrospectively.
