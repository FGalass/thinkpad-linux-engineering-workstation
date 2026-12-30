#!/usr/bin/env bash
# Non-privileged, read-only workstation inventory. No network or upload.
set -u
set -o pipefail
export LC_ALL=C

line() { printf '%s\n' "$1"; }
have() { command -v "$1" >/dev/null 2>&1; }
check() {
    local label="$1"
    shift
    local output
    if have "$1"; then
        if output=$("$@" 2>/dev/null); then
            printf '%s: %s\n' "$label" "${output:-no output}"
        else
            printf '%s: unavailable\n' "$label"
        fi
    else
        printf '%s: not installed\n' "$label"
    fi
}

line '=== Workstation baseline (local checks only) ==='
check 'Kernel' uname -r
if [[ -r /etc/os-release ]]; then
    awk -F= '$1=="PRETTY_NAME" {print "OS: " $2}' /etc/os-release
else
    line 'OS: unavailable'
fi
if have lscpu && cpu_info=$(lscpu 2>/dev/null); then
    cpu=$(awk -F: '$1 ~ /^Model name[[:space:]]*$/ {sub(/^[[:space:]]+/,"",$2); print $2; exit}' <<< "$cpu_info")
    printf 'CPU: %s\n' "${cpu:-unavailable}"
else
    line 'CPU: unavailable'
fi
if [[ -r /proc/meminfo ]]; then
    awk '/^MemTotal:|^MemAvailable:/ {printf "%s %.2f GiB\n",$1,$2/1048576}' /proc/meminfo
else
    line 'Memory: unavailable'
fi
if have df; then
    if disk=$(df -h --output=size,used,avail,pcent / 2>/dev/null | tail -n 1) && [[ -n "$disk" ]]; then
        printf 'Root filesystem (size/used/available/use): %s\n' "$disk"
    else
        line 'Root filesystem: unavailable'
    fi
fi

line '=== Desktop and tools ==='
check 'Niri' niri --version
if have niri; then
    if niri validate >/dev/null 2>&1; then
        line 'Niri configuration: validation passed'
    else
        line 'Niri configuration: validation failed or unavailable'
    fi
else
    line 'Niri configuration: not installed'
fi
check 'foot' foot --version
check 'Podman' podman --version
check 'Codex CLI' codex --version
check 'Alpaca Flatpak' flatpak info --show-version com.jeffser.Alpaca

line '=== Security and power ==='
check 'SELinux' getenforce
if have systemctl; then
    for service in firewalld tuned tuned-ppd; do
        # An inactive service is a meaningful result despite a nonzero exit.
        state=$(systemctl is-active "$service" 2>/dev/null) || :
        printf '%s: %s\n' "$service" "${state:-unavailable}"
    done
else
    line 'Service status: unavailable'
fi
check 'TuneD active profile' tuned-adm active
line 'Review all output before sharing. No files were changed.'
