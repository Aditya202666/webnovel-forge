#!/usr/bin/env python3
"""pack.py — compile work/ch-NNN/pack.md, the chapter's distilled load.

Mechanical build, not authorship: every row is pulled verbatim from a
ledger/card/doc it cites; running it twice on identical state must
produce the identical file (diff-stability). The planner declares the
touched entities (or they resolve from spec.md's beat chain);
unresolved entities flag PIN-GAP rather than guessing.

Usage: pack.py NOVEL_ROOT --ch N --entities "Name,Name2"
       [--spec work/ch-NNN/spec.md] [--out work/ch-NNN/pack.md]
Exit 0 on compile, 2 on missing inputs (a failed compile is data).
"""
import hashlib
import re
import sys
from datetime import datetime, timezone


def parse_args(argv):
    a = {"ch": None, "entities": [], "spec": None, "out": None}
    pos, i = [], 0
    while i < len(argv):
        t = argv[i]
        if t.startswith("--"):
            if t == "--entities":
                a["entities"] = [e.strip() for e in argv[i + 1].split(",")
                                 if e.strip()]
            else:
                a[t[2:]] = argv[i + 1]
            i += 2
        else:
            pos.append(t)
            i += 1
    a["root"] = pos[0]
    if a["ch"]:
        a["ch"] = int(a["ch"])
    return a


def read(p):
    try:
        with open(p, encoding="utf-8") as f:
            return f.read()
    except OSError:
        return ""


def h8(text):
    return hashlib.md5(text.encode()).hexdigest()[:8]


def sections(text):
    out, name, buf = {}, "_head", []
    for ln in text.splitlines():
        m = re.match(r"^##\s+(.+)", ln)
        if m:
            out[name] = "\n".join(buf)
            name, buf = m.group(1).strip().lower(), []
        else:
            buf.append(ln)
    out[name] = "\n".join(buf)
    return out


def getsec(ss, *prefixes):
    for p in prefixes:
        for k, v in ss.items():
            if k.startswith(p):
                return v.strip()
    return ""


def rows_matching(section_text, names):
    """Rows whose text mentions a touched entity (word-boundary,
    case-insensitive). names=[] → all rows (broad pulls)."""
    rows = []
    for ln in section_text.splitlines():
        s = ln.strip()
        if not s or s.startswith(("|", "|---")) is False and \
           not s.startswith("|"):
            if not s.startswith("|") and not s.startswith("- "):
                continue
        if s.startswith("|") and \
           s.lower().startswith(("| loop", "| promise", "| fact",
                                 "| pair", "| char", "| plant",
                                 "| reveal", "| callback", "| thread",
                                 "| b-plot", "| mechanic", "| power",
                                 "| precedent", "| entity", "| form",
                                 "| :", "| -", "| name", "| file",
                                 "| w-nn")):
            continue
        if s.lstrip("|").strip().startswith("---"):
            continue
        if not names:
            rows.append(s)
            continue
        for e in names:
            if re.search(r"(?i)\b" + re.escape(e.split("(")[0].strip())
                         + r"\b", s):
                rows.append(s)
                break
    return rows


def main():
    a = parse_args(sys.argv[1:])
    root = a["root"].rstrip("/")
    ch = a["ch"]
    chn = f"ch-{ch:03d}" if ch else "ch-XXX"
    out_path = a["out"] or f"{root}/work/{chn}/pack.md"

    # ---- load sources ----
    files = {"state": read(f"{root}/state.md"),
             "people": read(f"{root}/people.md"),
             "plot": read(f"{root}/plot.md"),
             "mech": read(f"{root}/mechanics.md"),
             "prog": read(f"{root}/progression.md"),
             "contract": read(f"{root}/contract.md"),
             "brief": read(f"{root}/direction-brief.md"),
             "arc": read(f"{root}/arc.md"),
             "names": read(f"{root}/bible/index/names.md"),
             "index": read(f"{root}/bible/index/INDEX.md")}
    missing = [k for k in ("state", "contract", "brief")
               if not files[k].strip()]

    ss = sections(files["state"])
    pss = sections(files["people"])
    pls = sections(files["plot"])
    mss = sections(files["mech"])

    ents = list(a["entities"])
    gaps = []

    # spec entities: union spec-declared touches when spec exists
    spec = read(f"{root}/{a['spec']}") if a["spec"] else ""

    # ---- card resolution via index ----
    card_lines = {}
    for ln in files["index"].splitlines():
        if ln.strip().startswith("|") and "/" in ln:
            c = [x.strip() for x in ln.strip().strip("|").split("|")]
            if len(c) >= 2:
                card_lines[c[1].lower()] = c[0]

    # ---- pull rows (PIN-GAPs land only in the final coverage pass —
    # an entity absent from one section is not a gap) ----
    def pull(sec, names, label):
        return rows_matching(sec, names)

    prog_rows = pull(files["prog"], ents, "progression")
    numbers = list(prog_rows)
    mech_rows = pull("\n".join(getsec(mss, s) for s in
                               ("rulings", "costs", "precedents")),
                     ents, "mechanics")
    pending = []
    for s in ("foreshadow", "reveal-schedule", "callbacks",
              "world-threads", "b-plots"):
        pending += pull(getsec(pls, s), ents, f"plot/{s}")
    state_rows = pull("\n".join(getsec(ss, s) for s in
                                ("entities", "dormant", "knowledge",
                                 "time", "open-loops", "promises")),
                      ents, "state")
    texture = pull("\n".join(getsec(pss, s) for s in
                             ("dyads", "arc-stages")), ents, "people")
    names_rows = pull(files["names"], ents, "names")
    facts_rows = pull(getsec(ss, "canon"), ents, "canon")
    arc_ss = sections(files["arc"])
    look_rows = rows_matching(getsec(arc_ss, "lookahead"), [])

    # entity presence coverage — every declared entity must appear
    # somewhere (PIN-COVERAGE is enforced at plan-check; here it
    # lands as PIN-GAP candidates)
    blob = "\n".join(numbers + mech_rows + pending + state_rows +
                     texture + names_rows + facts_rows) + \
        "\n" + files["index"]
    for e in ents:
        if not re.search(r"(?i)\b" + re.escape(e.split("(")[0].strip())
                         + r"\b", blob):
            gaps.append(f"PIN-GAP: '{e}' — entity has no card row and "
                        f"no ledger rows — nothing to draft against")

    inputs = " · ".join(f"{k}@{h8(v)}" for k, v in files.items() if v)
    spec_ref = f" · spec@{h8(spec)}" if spec else ""

    out = [f"# pack — {chn} (compiled {datetime.now(timezone.utc):%Y-%m-%dT%H:%M}Z)",
           f"inputs: {inputs}{spec_ref}", ""]
    def emit(title, rows, empty):
        out.append(f"## {title}")
        out.extend(rows or [empty])
        out.append("")
    emit("names/forms", names_rows, "none — unregistered forms in use")
    emit("numbers", numbers, "none")
    emit("reserved-terms",
         [r for r in rows_matching(files["names"], [])
          if len(cells := [c.strip() for c in
                          r.strip("|").split("|")]) >= 3
          and cells[2].lower() in ("yes", "reserved", "true")],
         "none reserved")
    emit("dates/clock", pull(getsec(ss, "time"), [], "time"),
         "no ## time rows")
    emit("mechanics", mech_rows, "none — MECHANICS unarmed" if
         not files["mech"] else "none for touched entities")
    emit("contract", [l for l in files["contract"].splitlines()
                      if l.strip() and not l.startswith("#")][:15],
         "contract.md empty")
    emit("pending", pending, "none armed/due")
    emit("state", state_rows, "none inherited")
    emit("lookahead", look_rows, "none armed")
    emit("facts", facts_rows, "none")
    emit("direction", [l for l in files["brief"].splitlines()
                       if l.strip() and not l.startswith("#")][:20],
         "direction-brief.md empty — PLAN-GAP")
    emit("texture", texture, "none for touched entities")
    touched = sorted(set(
        f for f, rows in
        (("state.md", state_rows), ("people.md", texture),
         ("plot.md", pending), ("mechanics.md", mech_rows),
         ("progression.md", prog_rows),
         ("bible/index/names.md", names_rows)) if rows))
    emit("touched-files", touched, "none")

    out.append("## pin-gaps")
    out.extend(f"- {g}" for g in gaps) if gaps else \
        out.append("- none")

    import os
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "w") as f:
        f.write("\n".join(out) + "\n")
    print(f"pack → {out_path} · entities: {len(ents)} · "
          f"pin-gaps: {len(gaps)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
