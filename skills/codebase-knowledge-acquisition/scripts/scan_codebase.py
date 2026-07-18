#!/usr/bin/env python3
import os
import subprocess
from pathlib import Path

ROOT = Path.cwd()
OUT = ROOT / "docs" / "codebase" / ".codebase-scan.txt"
SKIP = {".git", "node_modules", "dist", "build", ".next", "out", "__pycache__", ".venv", "venv"}
MANIFESTS = ["package.json", "pyproject.toml", "requirements.txt", "go.mod", "pubspec.yaml", "Chart.yaml", "values.yaml", "Dockerfile", "docker-compose.yml", ".gitlab-ci.yml"]

def run(cmd):
    try:
        return subprocess.check_output(cmd, cwd=ROOT, text=True, stderr=subprocess.DEVNULL).strip()
    except Exception:
        return ""

def files():
    for p in ROOT.rglob("*"):
        if any(part in SKIP for part in p.parts):
            continue
        if p.is_file():
            yield p

all_files = list(files())
by_ext = {}
for p in all_files:
    ext = p.suffix.lower() or "[no-ext]"
    by_ext[ext] = by_ext.get(ext, 0) + 1

OUT.parent.mkdir(parents=True, exist_ok=True)
with OUT.open("w", encoding="utf-8") as f:
    f.write("# Codebase scan\n\n")
    f.write(f"Root: {ROOT}\n")
    f.write(f"Files scanned: {len(all_files)}\n\n")
    f.write("## Git\n\n")
    f.write(run(["git", "rev-parse", "--show-toplevel"]) + "\n")
    f.write(run(["git", "branch", "--show-current"]) + "\n")
    f.write("\n## File types\n\n")
    for ext, count in sorted(by_ext.items(), key=lambda x: (-x[1], x[0]))[:40]:
        f.write(f"{ext}: {count}\n")
    f.write("\n## Manifests\n\n")
    for name in MANIFESTS:
        for p in ROOT.rglob(name):
            if any(part in SKIP for part in p.parts):
                continue
            f.write(str(p.relative_to(ROOT)) + "\n")
    f.write("\n## Largest files\n\n")
    for p in sorted(all_files, key=lambda x: x.stat().st_size, reverse=True)[:30]:
        f.write(f"{p.relative_to(ROOT)} {p.stat().st_size}\n")
print(OUT)
