#!/usr/bin/env python3
"""Host-level (never project-level) installer for INITIAL_PROMPT.md auto-loading.

Sets up or verifies one tiny marked pointer block in the global instruction files listed in a
caller-supplied data file. Mechanism names no harness and no project; paths are data and ~/ expands via HOME.

Once installed, editing INITIAL_PROMPT.md in git takes effect in future sessions with no re-run.
Re-run only to install on a new host, add target paths, or update the block after moving the bedrock clone.

Usage:
  python3 maintainer/install_host_prompt.py                 apply (idempotent), backs up originals first
  python3 maintainer/install_host_prompt.py --check         read-only: exit 0 iff every target points here
  python3 maintainer/install_host_prompt.py --rollback DIR [--yes]
  options: --targets FILE (default: maintainer/initial_prompt_targets.txt), --backup-dir DIR

Requires Python 3 stdlib and git. Backups default to $XDG_STATE_HOME/bedrock-initial-prompt-backups or
~/.local/state/bedrock-initial-prompt-backups — outside the git checkout so the repository never dirties.
"""
from pathlib import Path
import json
import os
import subprocess
import sys
import tempfile
from datetime import datetime, timezone

BEGIN = "<!-- INITIAL-PROMPT-BLOCK:START -->"
END = "<!-- INITIAL-PROMPT-BLOCK:END -->"


def build_block(master: Path) -> str:
    return (
        f"{BEGIN}\n"
        "Initial prompt (read first at session start, and again after /clear or context compaction if its content is no longer in context): "
        f"read `{master}` in full and follow it as this session's initial prompt. "
        "If that file is missing or unreadable, say so plainly to the maintainer and follow the repository's `AGENTS.md` and `MEMORY.md` instead — never assume it was loaded.\n"
        f"{END}\n"
    )


def apply_block(text: str, block: str) -> str:
    b, e = text.count(BEGIN), text.count(END)
    if b or e:
        if b != 1 or e != 1 or text.index(END) < text.index(BEGIN):
            raise SystemExit("target has malformed or duplicate INITIAL-PROMPT markers; refusing to touch it")
        start = text.index(BEGIN)
        stop = text.index(END) + len(END)
        return text[:start] + block.rstrip("\n") + text[stop:]
    if not text:
        return block
    if text.endswith("\n\n"):
        return text + block
    if text.endswith("\n"):
        return text + "\n" + block
    return text + "\n\n" + block


def atomic_write(path: Path, data: bytes, mode: int) -> None:
    fd, tmp = tempfile.mkstemp(dir=str(path.parent), prefix=".ipsync.")
    try:
        with os.fdopen(fd, "wb") as fh:
            fh.write(data)
        os.chmod(tmp, mode)
        os.replace(tmp, str(path))
    finally:
        if os.path.exists(tmp):
            os.unlink(tmp)


def rollback(backup_dir: Path, confirm: bool) -> int:
    manifest = json.loads((backup_dir / "manifest.json").read_text())
    for rec in manifest:
        print(("restore" if rec["backup"] else "remove (created by sync)") + f": {rec['target']}")
    if not confirm:
        print("dry run — pass --yes to perform rollback")
        return 0
    for rec in manifest:
        target = Path(rec["target"])
        if rec["backup"]:
            target.parent.mkdir(parents=True, exist_ok=True)
            atomic_write(target, (backup_dir / rec["backup"]).read_bytes(), rec["mode"])
        elif target.exists():
            target.unlink()
    print(f"rollback complete from {backup_dir}")
    return 0


def parse_args(argv):
    opts = {"targets": None, "backup_dir": None, "master": None, "check": False, "rollback": None, "yes": False}
    i = 0
    while i < len(argv):
        a = argv[i]
        if a == "--check":
            opts["check"] = True
        elif a == "--yes":
            opts["yes"] = True
        elif a in ("--targets", "--backup-dir", "--master", "--rollback"):
            if i + 1 >= len(argv):
                raise SystemExit(f"{a} needs a value")
            key = a[2:].replace("-", "_")
            opts[key] = argv[i + 1]
            i += 1
        else:
            raise SystemExit(f"unknown argument: {a}")
        i += 1
    return opts


def main() -> int:
    opts = parse_args(sys.argv[1:])
    if opts["rollback"]:
        return rollback(Path(opts["rollback"]).expanduser(), opts["yes"])

    script_dir = Path(__file__).resolve().parent
    master = Path(opts["master"]).expanduser().resolve() if opts["master"] else (script_dir.parent / "INITIAL_PROMPT.md").resolve()
    if not master.is_file() or master.stat().st_size == 0:
        raise SystemExit(f"master prompt missing or empty: {master}")
    tracked = subprocess.run(["git", "-C", str(master.parent), "ls-files", "--error-unmatch", master.name], capture_output=True)
    if tracked.returncode != 0:
        raise SystemExit(f"master prompt is not git-tracked in {master.parent} — commit it first so edits are versioned")

    targets_file = Path(opts["targets"]).expanduser() if opts["targets"] else script_dir / "initial_prompt_targets.txt"
    targets = []
    for line in targets_file.read_text().splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        expanded = os.path.expanduser(line) if line.startswith("~/") else line
        t = Path(expanded)
        if not t.is_absolute():
            raise SystemExit(f"target path is not absolute after expansion: {line}")
        if t not in targets:
            targets.append(t)
    if not targets:
        raise SystemExit("targets file lists no paths")

    if opts["check"]:
        bad = []
        expected = build_block(master).strip()
        for t in targets:
            text = t.read_text(encoding="utf-8") if t.is_file() else ""
            ok = text.count(BEGIN) == 1 and text.count(END) == 1 and text[text.index(BEGIN):text.index(END) + len(END)] == expected
            print(("ok:      " if ok else "MISSING: ") + str(t))
            if not ok:
                bad.append(str(t))
        if bad:
            print(f"check: {len(bad)} of {len(targets)} target(s) not wired to {master} — run without --check to fix")
            return 1
        print(f"check: all {len(targets)} target(s) wired to {master} (read-only)")
        return 0

    backup_dir = None
    if opts["backup_dir"]:
        base = Path(opts["backup_dir"]).expanduser()
    else:
        state_home = os.environ.get("XDG_STATE_HOME") or str(Path.home() / ".local" / "state")
        base = Path(state_home) / "bedrock-initial-prompt-backups"
    stamp = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    backup_dir = base / stamp
    n = 1
    while backup_dir.exists():
        n += 1
        backup_dir = base / f"{stamp}-{n}"
    backup_dir.mkdir(parents=True)
    os.chmod(str(backup_dir), 0o700)

    records, originals = [], []
    for idx, target in enumerate(targets):
        exists = target.is_file()
        data = target.read_bytes() if exists else None
        mode = (target.stat().st_mode & 0o777) if exists else 0o644
        bname = f"target-{idx:02d}.orig"
        if exists:
            (backup_dir / bname).write_bytes(data)
            os.chmod(str(backup_dir / bname), 0o600)
        records.append({"target": str(target), "backup": bname if exists else None, "mode": mode})
        originals.append((target, data, mode))
    (backup_dir / "manifest.json").write_text(json.dumps(records, indent=2) + "\n")

    for target, data, mode in originals:
        new_text = apply_block(data.decode("utf-8") if data is not None else "", block)
        new_bytes = new_text.encode("utf-8")
        target.parent.mkdir(parents=True, exist_ok=True)
        if new_bytes != (data or b""):
            atomic_write(target, new_bytes, mode)
        current = target.read_bytes()
        assert current.count(BEGIN.encode()) == 1 and current.count(END.encode()) == 1
        if data is not None:
            assert data.rstrip(b"\n") in current, f"original content not preserved verbatim in {target}"
        action = "unchanged (idempotent)" if data == current else ("created" if data is None else "updated block")
        print(f"{action}: {target} ({len(data or b'')} -> {len(current)} bytes)")
    print(f"backups and rollback manifest: {backup_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
