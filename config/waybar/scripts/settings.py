#!/usr/bin/env python3
# Aggregates bluetooth/network/volume/backlight/memory/cpu/power-profile into
# one gear icon's tooltip, since the target layout doesn't show them inline.
import json
import re
import subprocess

GEAR = ""


def run(cmd):
    try:
        return subprocess.run(cmd, capture_output=True, text=True, timeout=2).stdout.strip()
    except Exception:
        return ""


def bluetooth():
    out = run(["bluetoothctl", "show"])
    if "Powered: yes" not in out:
        return "Bluetooth: desligado"
    devices = [l for l in run(["bluetoothctl", "devices", "Connected"]).splitlines() if l.strip()]
    return f"Bluetooth: {len(devices)} conectado(s)" if devices else "Bluetooth: ligado"


def network():
    out = run(["nmcli", "-t", "-f", "TYPE,STATE,CONNECTION", "device"])
    for line in out.splitlines():
        parts = line.split(":")
        if len(parts) >= 3 and parts[1] == "connected" and parts[0] in ("wifi", "ethernet"):
            if parts[0] == "wifi":
                signal = "?"
                for l in run(["nmcli", "-t", "-f", "active,signal", "dev", "wifi"]).splitlines():
                    if l.startswith("yes:"):
                        signal = l.split(":")[1]
                return f"Wi-Fi: {parts[2]} ({signal}%)"
            return f"Ethernet: {parts[2]}"
    return "Rede: desconectado"


def volume():
    out = run(["wpctl", "get-volume", "@DEFAULT_AUDIO_SINK@"])
    m = re.search(r"([\d.]+)", out)
    if not m:
        return "Volume: ?"
    pct = round(float(m.group(1)) * 100)
    return f"Volume: {pct}%" + (" (mudo)" if "MUTED" in out else "")


def backlight():
    info = run(["brightnessctl", "-m"])
    parts = info.split(",")
    return f"Brilho: {parts[3].rstrip('%')}%" if len(parts) >= 4 else "Brilho: ?"


def memory():
    lines = run(["free", "-m"]).splitlines()
    if len(lines) < 2:
        return "Memória: ?"
    _, total, used = lines[1].split()[:3]
    pct = round(int(used) / int(total) * 100)
    return f"Memória: {pct}% ({used}MiB/{total}MiB)"


def cpu_load():
    try:
        with open("/proc/loadavg") as f:
            return f"Carga CPU (1min): {f.read().split()[0]}"
    except Exception:
        return "CPU: ?"


def power_profile():
    p = run(["powerprofilesctl", "get"])
    return f"Perfil de energia: {p}" if p else ""


def main():
    lines = [bluetooth(), network(), volume(), backlight(), memory(), cpu_load(), power_profile()]
    tooltip = "\n".join(l for l in lines if l)
    print(json.dumps({"text": GEAR, "tooltip": tooltip}))


if __name__ == "__main__":
    main()
