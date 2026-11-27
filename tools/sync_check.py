#!/usr/bin/env python3
"""sync_check.py — arithmetic candidates for the planner's sync.

Reads the ledger set (state.md + people.md + plot.md + mechanics.md)
+ handoff.md (+ optionally arc.md). Emits CANDIDATE flags — the
planner rules them semantically; this script never writes state and
never decides a contradiction. Parse failures are emitted, never
skipped silently.

Forge extension of the suite's tool: bound-alarms (a section over
its cap), cite-missing rows, ARC-STALL, the extra ledger
completeness rows.

Usage: sync_check.py STATE.md HANDOFF.md [--arc ARC.md]
       [--people PEOPLE.md] [--plot PLOT.md] [--mech MECHANICS.md]
       [--ch N] [--short N] [--mid N] [--long N]
Exit code is always 0 — flags are data, not errors.
"""
import re
import sys

SHORT_T, MID_T, LONG_T = 10, 10, 100
BOUNDS = {"state.md": 120, "people.md": 150, "plot.md": 150,
          "mechanics.md": 150, "progression.md": 200}
CITE = re.compile(r"\[(ch\.\d+|premise|spec|audit|book|system|backfill|"
                  r"derived-prose|audit-corrected)[^\]]*\]|"
                  r"→ch\.\d+", re.I)


def parse_args(argv):
    args = {"short": SHORT_T, "mid": MID_T, "long": LONG_T, "ch": None,
            "arc": None, "people": None, "plot": None, "mech": None}
    pos, i = [], 0
    while i < len(argv):
        a = argv[i]
        if a.startswith("--"):
            args[a[2:]] = argv[i + 1]
            i += 2
        else:
            pos.append(a)
            i += 1
    args["state"], args["handoff"] = pos[0], pos[1]
    for k in ("short", "mid", "long", "ch"):
        if args[k] is not None:
            args[k] = int(args[k])
    return args


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def rows_of(section_text):
    rows, cur = [], None
    for ln in section_text.splitlines():
        s = ln.strip()
        if s.startswith("|"):
            if cur is not None:
                rows.append(cur)
            cur = s
        elif cur is not None and ln.startswith((" ", "\t")) and s:
            cur += " " + s
        else:
            if cur is not None:
                rows.append(cur)
                cur = None
    if cur is not None:
        rows.append(cur)
    return rows


def cells(row):
    return [c.strip() for c in row.strip().strip("|").split("|")]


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
                return v
    return ""


def ch_of(text):
    m = re.search(r"ch\.?(\d+)", text)
    return int(m.group(1)) if m else None


def norm(t):
    return re.sub(r"[^a-z0-9]+", " ", t.lower()).split()


def overlap(a, b):
    sa, sb = set(norm(a)), set(norm(b))
    return len(sa & sb) / max(1, len(sa | sb))


def uncited_rows(section_text):
    """Ledger table rows missing a cite tag — invented-state flag."""
    bad = []
    for r in rows_of(section_text):
        if r.lower().startswith(("| loop", "| promise", "| fact",
                                 "| pair", "| char", "| plant",
                                 "| reveal", "| callback", "| thread",
                                 "| b-plot", "| mechanic", "| power",
                                 "| precedent", "| entity", "|---")):
            continue
        if not CITE.search(r):
            bad.append(r[:60])
    return bad


def main():
    a = parse_args(sys.argv[1:])
    st, ho = read(a["state"]), read(a["handoff"])
    ss, hs = sections(st), sections(ho)
    flags, parse_fail = [], []

    cur_ch = a["ch"] or ch_of(ho) or ch_of(st)
    if cur_ch is None:
        parse_fail.append("no chapter number found (--ch or handoff ch.N)")

    # ---- bound-alarm: ledgers over their caps ----
    files = {"state.md": a["state"]}
    if a["people"]:
        files["people.md"] = a["people"]
    if a["plot"]:
        files["plot.md"] = a["plot"]
    if a["mech"]:
        files["mechanics.md"] = a["mech"]
    for name, path in files.items():
        cap = BOUNDS.get(name)
        if cap:
            n = sum(1 for _ in open(path, encoding="utf-8"))
            if n > cap:
                flags.append(f"BOUND-ALARM {name}: {n} ln over cap "
                             f"{cap} — compact or migrate to cold file")

    # ---- loops: aging + book-class schedule check ----
    loops = rows_of(getsec(ss, "open-loops"))
    for r in loops:
        if r.lower().startswith(("| loop", "|---")):
            continue
        c = cells(r)
        if len(c) < 3:
            parse_fail.append(f"loop row <3 cells: {r[:60]}")
            continue
        lid = c[0].split(":")[0].strip()
        opened = ch_of(c[1]) or ch_of(c[0])
        status = c[-1].lower()
        if "book" in status:
            if not re.search(r"b-\d+|exit-promise|book\.md", r, re.I):
                flags.append(f"UNSCHEDULED-BOOK {lid}: book-class loop "
                             f"with no beat/exit-promise cite")
            continue
        if cur_ch is not None and opened is not None:
            age = cur_ch - opened
            lim = a["long"]
            if "short" in status:
                lim = a["short"]
            elif "mid" in status or "phase" in status:
                lim = a["mid"]
            if age > lim:
                flags.append(f"OVERDUE {lid}: age {age} > threshold "
                             f"{lim} (status: {c[-1]})")

    # ---- cite-missing rows (invented state) ----
    for sec_name in ("canon", "promises"):
        for r in uncited_rows(getsec(ss, sec_name)):
            flags.append(f"UNCITED-ROW {sec_name}: '{r}' — a row "
                         f"without a cite is invented state")
    if a["mech"]:
        mss = sections(read(a["mech"]))
        for sec_name in ("rulings", "costs", "precedents"):
            for r in uncited_rows(getsec(mss, sec_name)):
                flags.append(f"UNCITED-ROW mechanics/{sec_name}: "
                             f"'{r}'")
    if a["plot"]:
        pss = sections(read(a["plot"]))
        for sec_name in ("foreshadow", "reveal", "callbacks",
                         "world-threads", "b-plots"):
            for r in uncited_rows(getsec(pss, sec_name)):
                flags.append(f"UNCITED-ROW plot/{sec_name}: '{r}'")

    # ---- ARC-STALL: arc-stages held >2 consecutive chapters ----
    if a["people"]:
        pss = sections(read(a["people"]))
        for r in rows_of(getsec(pss, "arc-stages")):
            if r.lower().startswith(("| char", "|---")):
                continue
            c = cells(r)
            m = re.search(r"hold\s*[x×]?\s*(\d+)", r, re.I)
            if m and int(m.group(1)) > 2:
                flags.append(f"ARC-STALL {c[0]}: stage held "
                             f"{m.group(1)} chapters (>2 cap)")

    # ---- entities: dormancy candidates ----
    ent_sec = getsec(ss, "entities")
    dorm = []
    for ln in ent_sec.splitlines():
        s = ln.strip()
        if s.startswith("##"):
            break
        if s.startswith("- "):
            ls = ch_of(s)
            if ls is not None and cur_ch and cur_ch - ls >= 10:
                dorm.append((s[:50], ls))
    for name, ls in dorm:
        flags.append(f"DORMANCY-CANDIDATE: {name} (last-seen ch.{ls}, "
                     f"{cur_ch - ls} ch silent)")

    # ---- handoff completeness (the full digest) ----
    want = ["log-row", "loop-deltas", "canon", "entities",
            "knowledge", "time", "reader-state", "people-deltas",
            "plot-deltas", "owed-beats"]
    mech = a["mech"] is not None
    if mech:
        want += ["progression", "mechanics"]
    for w in want:
        body = getsec(hs, w, w.replace("-", " "))
        if not body.strip():
            flags.append(f"HANDOFF-MISSING: '{w}' section empty/absent")

    # ---- entity location drift ----
    st_entities = "\n".join(c for c in ent_sec.splitlines()
                            if c.strip().startswith("- "))
    for ln in getsec(hs, "entities").splitlines():
        s = ln.strip()
        if not s.startswith(("- ", "* ")):
            continue
        name = s.lstrip("-* ").split("—")[0].split("-")[0].strip()[:40]
        m = re.search(r"\bat\s+([^·|\n,;]+)", s)
        if not name or not m:
            continue
        for st_ln in st_entities.splitlines():
            if name.lower() in st_ln.lower():
                sm = re.search(r"\bat\s+([^·|\n,;]+)", st_ln)
                if sm and sm.group(1).strip() != m.group(1).strip():
                    flags.append(
                        f"LOCATION-DRIFT {name}: handoff says at "
                        f"'{m.group(1).strip()}', state says "
                        f"'{sm.group(1).strip()}'")
                break

    # ---- canon dedupe candidates ----
    existing = [r for r in rows_of(getsec(ss, "canon"))
                if not r.lower().startswith(("| fact", "|---"))]
    for ln in getsec(hs, "canon").splitlines():
        s = ln.strip()
        if not s.startswith(("- ", "* ")):
            continue
        for ex in existing:
            # strip the delta prefix (`+ `) before comparing
            body = s[3:].strip() if s[:3] in ("- +", "* +") else s
            if norm(body) == norm(ex):
                flags.append(f"ALREADY-SYNCED '{s[:50]}' — exact "
                             f"match in state; handoff re-applied "
                             f"(informational, not a dup)")
                break
            if overlap(s, ex) > 0.55:
                flags.append(f"CANON-DUP?: '{s[:50]}' ≈ existing row "
                             f"'{ex[:50]}'")
                break

    # ---- needs-spec deadline misses (arc.md lookahead) ----
    if a["arc"]:
        arc = read(a["arc"])
        for ln in arc.splitlines():
            if "needs-spec" in ln.lower() or "nothing →" in ln:
                dl = ch_of(ln)
                if dl is not None and cur_ch and cur_ch >= dl:
                    flags.append(
                        f"NEEDS-SPEC PAST-DEADLINE: {ln.strip()[:70]}")

    out = ["# sync_check — candidate flags (planner rules them)"]
    out += [f"- {f}" for f in flags] or ["- (none)"]
    out.append(f"\nparse-fail: {len(parse_fail)}")
    out += [f"  ! {p}" for p in parse_fail]
    out.append(f"flags: {len(flags)} · parse-fail: {len(parse_fail)}")
    print("\n".join(out))
    return 0


if __name__ == "__main__":
    sys.exit(main())
