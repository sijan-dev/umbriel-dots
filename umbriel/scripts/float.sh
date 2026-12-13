#!/bin/sh

focused_field() {
    umbriel focused-window --json 2>/dev/null | python3 -c '
import json, sys
try:
    print(json.load(sys.stdin).get(sys.argv[1], ""))
except Exception:
    pass
' "$1"
}

window_floating() {
    umbriel windows --json 2>/dev/null | python3 -c '
import json, sys
try:
    for w in json.load(sys.stdin):
        if w.get("id") == sys.argv[1]:
            print("true" if w.get("floating") else "false")
            break
except Exception:
    pass
' "$1"
}

id=$(focused_field id)
was_floating=$(focused_field floating)
[ -n "$id" ] || exit 0

umbriel msg window-toggle-floating "$id" >/dev/null 2>&1 || true

# Only act when this press entered floating (tiled -> floating).
# Toggling to tiled, or a refused toggle (e.g. stacking layout), is left alone.
[ "$was_floating" = "False" ] || exit 0

now=$(window_floating "$id")
tries=0
while [ "$now" != "true" ] && [ "$tries" -lt 20 ]; do
    sleep 0.05
    now=$(window_floating "$id")
    tries=$((tries + 1))
done
[ "$now" = "true" ] || exit 0

# Extent actions target the focused window; the toggle target was focused.
umbriel msg window-focus "$id" >/dev/null 2>&1 || true
# Floating extents are fractions of the usable area: primary = width, secondary = height.
umbriel msg window-set-primary-extent 0.65 >/dev/null 2>&1 || true
umbriel msg window-set-secondary-extent 0.75 >/dev/null 2>&1 || true
umbriel msg window-move-to center 0 0 --window "$id" >/dev/null 2>&1 || true
