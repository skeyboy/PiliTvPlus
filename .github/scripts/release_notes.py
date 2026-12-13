#!/usr/bin/env python3
"""Build a Chinese release note grouped by 新增 / 优化 / Bug 修复.

The curated CHANGELOG.md section for the released version is kept verbatim.
On top of it, commit subjects since the previous tag are grouped by
conventional-commit prefix so work that was not written into the changelog is
still visible in the release.
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

BUCKETS: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("新增", ("feat", "feature", "add")),
    ("优化", ("refactor", "perf", "style", "docs", "chore", "build", "ci", "test")),
    ("Bug 修复", ("fix", "bugfix", "hotfix", "revert")),
)
OTHER = "其他"
SUBJECT = re.compile(r"^([A-Za-z]+)(?:\(.+?\))?!?:\s*(.+)$")


def changelog_section(root: Path, version: str) -> str:
    """Returns the content of `## <version>` up to the next level-2 heading."""
    path = root / "CHANGELOG.md"
    if not path.exists():
        return ""
    lines = path.read_text(encoding="utf-8").splitlines()
    wanted = version.lstrip("v").strip().lower()
    capture = False
    collected: list[str] = []
    for line in lines:
        if line.startswith("## "):
            if capture:
                break
            title = line[3:].strip().lstrip("v").strip().lower()
            capture = title == wanted
            continue
        if capture:
            collected.append(line)
    return "\n".join(collected).strip()


def commit_subjects(since: str | None, root: Path) -> list[str]:
    command = ["git", "log", "--pretty=format:%s", "--no-merges"]
    if since:
        command.append(f"{since}..HEAD")
    try:
        completed = subprocess.run(
            command,
            cwd=root,
            check=True,
            capture_output=True,
            text=True,
        )
    except (subprocess.CalledProcessError, FileNotFoundError) as error:
        print(f"warning: could not read git history: {error}", file=sys.stderr)
        return []
    return [line.strip() for line in completed.stdout.splitlines() if line.strip()]


def group_commits(subjects: list[str]) -> dict[str, list[str]]:
    grouped: dict[str, list[str]] = {name: [] for name, _ in BUCKETS}
    grouped[OTHER] = []
    for subject in subjects:
        match = SUBJECT.match(subject)
        kind = match.group(1).lower() if match else ""
        text = match.group(2) if match else subject
        bucket = next(
            (name for name, prefixes in BUCKETS if kind in prefixes),
            OTHER,
        )
        grouped[bucket].append(text.strip())
    return grouped


def render(root: Path, version: str, since: str | None) -> str:
    parts: list[str] = [f"## PiliTvPlus {version}", ""]

    curated = changelog_section(root, version)
    if curated:
        parts.extend([curated, ""])

    grouped = group_commits(commit_subjects(since, root))
    changes = [name for name, _ in BUCKETS if grouped[name]] + (
        [OTHER] if grouped[OTHER] else []
    )
    if changes:
        parts.extend(["### 提交明细", ""])
        for name in changes:
            parts.append(f"#### {name}")
            parts.append("")
            parts.extend(f"- {item}" for item in grouped[name])
            parts.append("")
    elif not curated:
        parts.append("本次发布暂无变更记录。")
        parts.append("")

    # `published_at` is not needed; every build ships one universal APK named
    # after its tag so users can tell builds apart without opening the file.
    return "\n".join(parts).rstrip() + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", required=True, help="Release tag or version")
    parser.add_argument("--since", default=None, help="Previous tag for git log")
    parser.add_argument(
        "--repo-root",
        default=".",
        type=Path,
        help="Repository root containing CHANGELOG.md",
    )
    parser.add_argument("--output", type=Path, default=None)
    args = parser.parse_args()

    notes = render(args.repo_root.resolve(), args.version, args.since)
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(notes, encoding="utf-8")
    else:
        sys.stdout.write(notes)


if __name__ == "__main__":
    main()
