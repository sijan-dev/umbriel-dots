#!/usr/bin/env python3
"""Regenerate noctalia/config.toml from the live merged config.

Runs `noctalia config export --credentials omit`, then:
  - blanks every `api_key = "..."`  (--credentials omit misses plugin keys
    that are not marked secret upstream, so this step is mandatory)
  - rewrites $HOME -> @HOME@
  - drops stale DP-1 lockscreen/wallpaper sections from the old template config
  - rewrites bundled-wallpaper paths to the top-level names in wallpapers/
Usage: noctalia-sync.py   (run manually; writes ../noctalia/config.toml)
"""
import pathlib
import re
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parent.parent
HOME = str(pathlib.Path.home())

HEADER = (
    "# Merged Noctalia config (hand-written layer + GUI settings layer).\n"
    "# Regenerate with: noctalia config export --credentials omit  (then re-redact api_key + @HOME@)\n"
    "# Installs to ~/.config/noctalia/config.toml - GUI changes land in ~/.local/state/noctalia/settings.toml and win until re-synced.\n"
)

# Specific long paths -> bundled top-level wallpapers/ names.
REPLACEMENTS = [
    ("@HOME@/Pictures/wallpapers/walls/gruvbox/a_rocky_beach_with_waves_crashing_on_the_shore.png",
     "@HOME@/Pictures/wallpapers/a_rocky_beach_with_waves_crashing_on_the_shore.png"),
    ("@HOME@/Pictures/wallpapers/wally/others/sunset-scenery-minimalist.jpg",
     "@HOME@/Pictures/wallpapers/sunset-scenery-minimalist.jpg"),
    ("@HOME@/Pictures/wallpapers/wally/others/women-sky.jpg",
     "@HOME@/Pictures/wallpapers/women-sky.jpg"),
    ("@HOME@/Pictures/wallpapers/walls/evangelion/a_logo_of_a_ball.jpg",
     "@HOME@/Pictures/wallpapers/a_logo_of_a_ball.jpg"),
    ("@HOME@/Pictures/wallpapers/wally/", "@HOME@/Pictures/wallpapers/"),
    ("@HOME@/Pictures/wallpapers/walls/anime", "@HOME@/Pictures/wallpapers"),
]


def main() -> int:
    if not _which("noctalia"):
        print("noctalia-sync: noctalia binary not found, skipping", file=sys.stderr)
        return 1
    raw = subprocess.run(
        ["noctalia", "config", "export", "--credentials", "omit"],
        capture_output=True, text=True, check=True,
    ).stdout

    kept, skip = [], False
    for line in raw.splitlines():
        stripped = line.strip()
        if re.match(r"^\[.*\]\s*$", stripped):
            if "lockscreen-login-box@DP-1" in stripped or stripped == "[wallpaper.monitors.DP-1]":
                skip = True
                continue
            skip = False
        if not skip:
            kept.append(line)
    text = "\n".join(kept) + "\n"

    # Redact credentials the exporter does not know about, then portable-ify.
    text = re.sub(r'^(\s*api_key\s*=\s*)".*"',
                  r'\1""  # TODO: fill in via the plugin GUI (never commit a real key)',
                  text, flags=re.M)
    text = text.replace(HOME, "@HOME@")
    for old, new in REPLACEMENTS:
        text = text.replace(old, new)

    if re.search(r'api_key\s*=\s*"(?!")[^"]+"', text):
        print("noctalia-sync: ERROR api_key still present after redaction, aborting", file=sys.stderr)
        return 1

    dest = REPO / "noctalia" / "config.toml"
    dest.write_text(HEADER + text)
    print(f"noctalia-sync: wrote {dest}")
    return 0


def _which(cmd: str) -> bool:
    import shutil
    return shutil.which(cmd) is not None


if __name__ == "__main__":
    raise SystemExit(main())
