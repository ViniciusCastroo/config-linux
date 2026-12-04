#!/usr/bin/env python3
import json, os, socket, subprocess, sys

WORKSPACES = range(1, 7)

# checked as substrings of the window class, since snap/flatpak builds
# mangle it (e.g. Firefox's snap reports class "firefox_firefox").
ICONS = (
    ("firefox", "󰈹"),
    ("chrome", "󰊯"),
    ("chromium", "󰊯"),
    ("kitty", "󰆍"),
    ("spotify", "󰓇"),
    ("thunar", "󰉋"),
    ("nautilus", "󰉋"),
    ("code", "󰨞"),
    ("discord", "󰙯"),
    ("vesktop", "󰙯"),
)
DEFAULT_ICON = ""


def icon_for(cls):
    for needle, glyph in ICONS:
        if needle in cls:
            return glyph
    return DEFAULT_ICON

DOT = "●"
ACCENT = "#2281fd"


def hyprctl_json(cmd):
    out = subprocess.run(["hyprctl", "-j", cmd], capture_output=True, text=True)
    try:
        return json.loads(out.stdout or "null")
    except json.JSONDecodeError:
        return None


def render():
    clients = hyprctl_json("clients") or []
    active = hyprctl_json("activeworkspace") or {}
    active_id = active.get("id")

    by_ws = {}
    for c in clients:
        ws_id = (c.get("workspace") or {}).get("id")
        if ws_id is None or ws_id in by_ws:
            continue
        by_ws[ws_id] = (c.get("class") or "").lower()

    parts = []
    for ws in WORKSPACES:
        cls = by_ws.get(ws)
        glyph = icon_for(cls) if cls else DOT
        if ws == active_id:
            parts.append(f"<span color='{ACCENT}' weight='900'>{glyph}</span>")
        elif cls:
            parts.append(glyph)
        else:
            parts.append(f"<span alpha='45%'>{glyph}</span>")

    text = " ".join(parts)
    tooltip = f"Workspace {active_id}" if active_id else ""
    print(json.dumps({"text": text, "tooltip": tooltip}), flush=True)


def socket_path():
    runtime = os.environ["XDG_RUNTIME_DIR"]
    sig = os.environ["HYPRLAND_INSTANCE_SIGNATURE"]
    return f"{runtime}/hypr/{sig}/.socket2.sock"


RELEVANT = (
    "workspace>>", "openwindow>>", "closewindow>>", "movewindow>>",
    "activewindow>>", "focusedmon>>", "createworkspace>>", "destroyworkspace>>",
)


def main():
    render()
    # ponytail: reconnect loop kept minimal — if the hyprland socket drops
    # (e.g. hyprland restart), exit and let waybar respawn this exec.
    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as s:
        s.connect(socket_path())
        buf = b""
        while True:
            data = s.recv(4096)
            if not data:
                break
            buf += data
            while b"\n" in buf:
                line, buf = buf.split(b"\n", 1)
                event = line.decode(errors="ignore")
                if event.startswith(RELEVANT):
                    render()


if __name__ == "__main__":
    try:
        main()
    except Exception:
        sys.exit(1)
