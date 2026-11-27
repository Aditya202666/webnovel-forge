#!/usr/bin/env python3
"""mechanics_check.py — the systems-fantasy detector: on-page stated
numbers/rules vs the rulebook + live ledgers.

Reads the draft + system.md + mechanics.md + progression.md. Extracts
numeric assertions near mechanic vocabulary (digits AND number-words —
"three essence", "level four") and reconciles them against ledger
rows. Mismatch candidates need ≥2 shared content words to bind —
a bare "one essence" can't be convicted against "essence 12" by
arithmetic alone (the semantic ruling stays the planner's/VERIFY's).

Flag classes: STAT-MISMATCH, COST-MISMATCH, RULE-MISMATCH,
UNPLANTED-MECHANIC (a powered assertion with no governing row).

Usage: mechanics_check.py DRAFT.txt --system system.md
       --mech mechanics.md --prog progression.md
Exit 0 always — candidates are data.
"""
import re
import sys

NUMWORD = {"one": 1, "two": 2, "three": 3, "four": 4, "five": 5,
           "six": 6, "seven": 7, "eight": 8, "nine": 9, "ten": 10,
           "eleven": 11, "twelve": 12, "fifteen": 15, "twenty": 20,
           "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60,
           "seventy": 70, "eighty": 80, "ninety": 90, "hundred": 100}
NUM_RE = r"(\d+(?:\.\d+)?|one|two|three|four|five|six|seven|eight|" \
         r"nine|ten|eleven|twelve|fifteen|twenty|thirty|forty|fifty|" \
         r"sixty|seventy|eighty|ninety|hundred)"
WORDS = (r"(?:cost|costs|spend|spent|spends|drain|drains|burn|burns|"
         r"essence|mana|stamina|pool|charge|charges|cooldown|duration|"
         r"second|seconds|minute|minutes|hour|hours|level|levels|rank|"
         r"ranks|tier|tiers|stage|cap|caps|capped|xp|exp|strength|"
         r"agility|dexterity|vitality|wisdom|intelligence|perception|"
         r"willpower|luck|health|hp|stat|stats|points?|cycles?|cores?|"
         r"realm|realms|grade|grades|integrity|feed|feeds)")
COST_HINT = re.compile(r"(?i)cost|spend|spent|drain|burn|price|pays|"
                       r"per hour|an hour|rate|feed")
RULE_HINT = re.compile(r"(?i)rule|cannot|can't|never|always|cap|limit|"
                       r"no more than|at most")


def parse_args(argv):
    a = {"system": None, "mech": None, "prog": None}
    pos, i = [], 0
    while i < len(argv):
        t = argv[i]
        if t.startswith("--"):
            a[t[2:]] = argv[i + 1]
            i += 2
        else:
            pos.append(t)
            i += 1
    a["draft"] = pos[0]
    return a


def read(p):
    with open(p, encoding="utf-8") as f:
        return f.read()


def key(t):
    return re.sub(r"[^a-z0-9]+", " ", t.lower()).strip()


def cells(row):
    return [c.strip() for c in row.strip().strip("|").split("|")]


def numval(tok):
    tok = tok.lower()
    return float(tok) if re.match(r"^\d", tok) else \
        float(NUMWORD.get(tok, 0))


def ledger_rows(text):
    rows = []
    for ln in text.splitlines():
        s = ln.strip()
        if not s.startswith("|"):
            continue
        c = cells(s)
        if len(c) < 3 or c[0].lower() in ("entity", "---", ":---",
                                          "power", "mechanic"):
            continue
        rows.append(c)
    return rows


def table_facts(*texts):
    """Fact-rows: `|` ledger rows AND `**term**: desc` bullet rows —
    a rulebook's schema bullets are rows too."""
    rows = []
    for t in texts:
        for ln in t.splitlines():
            s = ln.strip()
            if s.startswith("|") and not re.match(r"^\|[\s:-]+\|", s):
                c = cells(s)
                if c and c[0].lower() not in ("---", ":---"):
                    rows.append(c)
            elif re.match(r"^-\s+\*\*", s):
                rows.append([re.sub(r"\*\*", "", s)])
    return rows


def metric_names(*texts):
    names = set()
    for t in texts:
        for w in re.findall(r"(?i)\b(essence|mana|stamina|hp|xp|chi|qi|"
                            r"ki|aura|aether|will|core|cores|cycles?|"
                            r"levels?|tiers?|ranks?|realms?|stages?|"
                            r"strength|agility|dexterity|vitality|"
                            r"intelligence|wisdom|perception|willpower|"
                            r"charisma|luck|endurance|focus|spirit|"
                            r"integrity|points?|marks?|favor|favors|"
                            r"favours?|credit|credits|debt|debts|"
                            r"standing|seal|seals)\b", t):
            names.add(w.lower())
        # the novel's OWN metric/currency terms — `**term**` tokens
        # in system.md's schema section declare the vocabulary
        for w in re.findall(r"\*\*([a-z][a-z-]{2,20})\*\*", t):
            names.add(w.lower())
    return {n for n in names if 2 <= len(n) <= 30}


def draft_assertions(text, metrics=frozenset()):
    """[(line_no, line, num, ctx)] — numeric assertions adjacent to
    mechanic vocabulary — generic WORDS + the novel's own harvested
    metric terms (marks, debt, standing…)."""
    out = []
    vocab = WORDS[:-1] + "|" + "|".join(sorted(metrics)) + ")" \
        if metrics else WORDS
    pat = re.compile(r"(?i)(?<![a-z-])(" + vocab +
                     r")[^.\n]{0,40}?\b" + NUM_RE + r"\b|\b" +
                     NUM_RE + r"\b[^.\n]{0,40}?\b(" + vocab + r")")
    for i, ln in enumerate(text.splitlines(), 1):
        s = ln.strip()
        if not s or s.startswith("#"):
            continue
        for m in pat.finditer(s):
            ctx = s  # the whole line is the binding context — the
                     # match alone ("burned four") loses the subject
            nm = re.search(NUM_RE, m.group(0))
            if nm:
                out.append((i, s[:110], nm.group(0), ctx[:90]))
    return out


def shared_words(ctx, row_text):
    """Content words (>3 chars) shared between the assertion context
    and a fact row."""
    a = set(key(ctx).split())
    b = set(key(row_text).split())
    return {w for w in a & b if len(w) > 3}


def main():
    a = parse_args(sys.argv[1:])
    draft = read(a["draft"])
    syst = read(a["system"]) if a["system"] else ""
    mech = read(a["mech"]) if a["mech"] else ""
    prog = read(a["prog"]) if a["prog"] else ""

    flags = []
    facts = table_facts(syst, mech, prog)
    metrics = metric_names(syst, mech, prog)
    asserts = draft_assertions(draft, metrics)
    draft_lines = draft.splitlines()

    for line_no, line, num, ctx in asserts:
        val = numval(num)
        best = None
        for row in facts:
            rt = " | ".join(row)
            sh = shared_words(ctx, rt)
            if len(sh) > len(best[1] if best else ()):
                best = (row, sh)
        weak = best is None or len(best[1]) < 2
        if weak:
            # compound/proper mechanic tokens not present in any row —
            # "the warding-cant held for twelve seconds" shares the
            # generic 'cant' but the WARDING-CANT itself is unplanted
            # sentences wrap across lines — the compound can sit a
            # line above its number. Join prev+current line for the
            # search.
            span = " ".join(draft_lines[max(0, line_no - 2):line_no])
            compounds = re.findall(r"(?i)\b[a-z]+-[a-z]+\b", span)
            all_facts = " | ".join(" | ".join(r) for r in facts).lower()
            # generic compounds (half-second, cross-road) — last segment
            # in the mechanic vocabulary = an ordinary word, not a
            # mechanic name
            generic_tail = set(WORDS.strip("()").split("|")) | \
                metrics | {m.rstrip("s") for m in metrics}
            # the compound must carry the assertion — its subject.
            # Gap between compound end and number start ≤ ~25 chars
            # catches "warding-cant held for twelve seconds" while
            # passing "gate-beam … [40 chars] … ten thousand"
            nm_pos = span.lower().find(num.lower())
            planted_new = [c for c in compounds
                           if c.lower() not in all_facts and
                           c.lower().rsplit("-", 1)[-1] not in
                           generic_tail and
                           0 <= nm_pos and
                           0 <= nm_pos -
                           (span.lower().find(c.lower()) +
                            len(c)) <= 25]
            if planted_new or best is None:
                if planted_new or \
                   any(m in ctx.lower() for m in metrics) or \
                   re.search(r"(?i)cost|spend|burn|level|cooldown|"
                             r"cap\b|pool|points?", ctx):
                    subj = planted_new[0] if planted_new else ctx[:60]
                    flags.append(
                        f"UNPLANTED-MECHANIC L{line_no}: "
                        f"'{subj}' — numeric assertion with no "
                        f"governing system/mechanics/progression row")
            continue
        row, sh = best
        nums_in_fact = [numval(x) for x in
                        re.findall(NUM_RE, " | ".join(row))]
        if nums_in_fact and val not in nums_in_fact:
            if COST_HINT.search(ctx):
                cls = "COST-MISMATCH"
            elif RULE_HINT.search(ctx):
                cls = "RULE-MISMATCH"
            else:
                cls = "STAT-MISMATCH"
            flags.append(
                f"{cls} L{line_no}: page says '{ctx[:70]}' — "
                f"ledger/rulebook row '{' | '.join(row)[:70]}' "
                f"carries {nums_in_fact[:3]}")

    if not prog.strip():
        flags.append("PROGRESSION-ABSENT: no progression.md rows — "
                     "mechanics reconcile unarmed")
    if not syst.strip():
        flags.append("SYSTEM-ABSENT: no system.md — the rulebook "
                     "this genre needs is missing")

    print("# mechanics_check — candidate flags (planner/VERIFY rule)")
    for f in flags or ["- (none)"]:
        print(f if f.startswith("-") else f"- {f}")
    print(f"\nassertions seen: {len(asserts)} · metric vocab: "
          f"{len(metrics)}")
    print(f"flags: {len(flags)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
