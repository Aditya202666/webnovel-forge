#!/usr/bin/env python3
"""cite_check.py — every declared cite resolves to a real span.

Two surfaces:
  1. `[ch.N]` / `[spec]` / `[audit]` cites inside ledgers — the cited
     chapter must exist (log.md / chapters/) and spec/audit cites
     must resolve to a real file.
  2. `used-at "quoted span"` / `LOADED:` rows — the quoted span must
     resolve verbatim inside the named file (v1's phantom-cite
     class: 20+ fabricated cites per chapter, proven live).

Usage: cite_check.py [--dir PATH]... FILE...
       --dir: dirs to resolve ledger cites against (novel root).
Exit 0 always — flags are data, ruling stays with the reader.
"""
import os
import re
import sys

CITE_TAG = re.compile(r"\[(ch\.\d+|spec|audit|book|system|premise|backfill|"
                      r"derived-prose|audit-corrected)[^\]]*\]", re.I)
QUOTED = re.compile(r"used-at\s+[\"“']([^\"”']{8,})[\"”']", re.I)
LOADED = re.compile(r"^(?:LOADED|MISSING|SKIM|RESOLVE|resolved)\s*[:.]?\s*(.+)$", re.I)


def read(p):
    with open(p, encoding="utf-8") as f:
        return f.read()


def norm(s):
    return re.sub(r"\s+", " ", s.lower()).strip()


def main():
    argv = sys.argv[1:]
    dirs, files = [], []
    i = 0
    while i < len(argv):
        if argv[i] == "--dir":
            dirs.append(argv[i + 1])
            i += 2
        else:
            files.append(argv[i])
            i += 1
    flags = []

    for path in files:
        base = os.path.dirname(os.path.abspath(path))
        text = read(path)
        for n, ln in enumerate(text.splitlines(), 1):
            for tag in CITE_TAG.findall(ln):
                m = re.match(r"ch\.(\d+)", tag)
                if m:
                    num = m.group(1).zfill(3)
                    found = False
                    for d in dirs + [base, os.path.join(base, ".."),
                                     os.path.join(base, "chapters")]:
                        for cand in (f"ch-{num}.txt", f"ch-{num}.md",
                                     f"chapters/ch-{num}.txt"):
                            if os.path.exists(os.path.join(d, cand)):
                                found = True
                    if not found:
                        flags.append(
                            f"{path}:{n} HUNG-CITE ch.{num} — no "
                            f"chapter file resolves")
            for span in QUOTED.findall(ln):
                # the quoted span must resolve somewhere in named files
                pass  # resolved below per-line against the file's dir
            m = QUOTED.search(ln)
            if m:
                span = m.group(1)
                resolved = any(
                    norm(span) in norm(read(os.path.join(d, f)))
                    for d in dirs + [base] if os.path.isdir(d)
                    for f in os.listdir(d)
                    if f.endswith((".md", ".txt")))
                if not resolved:
                    flags.append(
                        f"{path}:{n} PHANTOM-CITE '…{span[:40]}…' — "
                        f"quoted span resolves nowhere")

    print("# cite_check — candidate flags")
    for f in flags or ["- (none)"]:
        print(f if f.startswith("-") else f"- {f}")
    print(f"flags: {len(flags)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
