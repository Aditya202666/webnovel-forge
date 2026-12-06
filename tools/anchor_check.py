#!/usr/bin/env python3
"""anchor_check.py — the anchor's two mechanical passes.

--derive: measure a gold reference text (bible/anchor/source/*.txt)
          into fingerprint.md rows — sentence-length bands, paragraph
          grain, dialogue ratio, interiority-mark density, exclamation
          and speechless-beat density, connector candidates. Numbers
          are data, cite-tagged to their source file. The QUANTIFIED
          layer only — the qualitative card (named moves) lives in a
          register card/template, cited never duplicated.
--echo:   scan a draft vs ALL anchor text (source/ + excerpts/) for
          borrowed expression — shared word-runs (n-grams, default
          >=7) emit ECHO rows. Class: FAIL while any manifest status
          is `external`, FLAG once all anchors are `own`.

Usage:
  anchor_check.py --derive <bible/anchor/> [--out fingerprint.md]
  anchor_check.py --echo <draft> --anchor <bible/anchor/> [--min N]

Exit 0 always — findings are data. Reads files only; NEVER fetches.
Image-echo (shared-simile detection) is a v2 candidate — the n-gram
gate is the load-bearing check.
"""
import glob
import os
import re
import sys

ECHO_MIN = 7  # words; below this, shared phrasing is coincidence-grade


def words_of(text):
    return re.findall(r"[A-Za-z0-9'’\-]+", text.lower())


def sentences(text):
    # naive split on sentence terminals — approx, bands not precision
    return [s for s in re.split(r"(?<=[.!?…])\s+", text) if s.strip()]


def paragraphs(text):
    return [p for p in re.split(r"\n\s*\n", text) if p.strip()]


def pct(sorted_vals, q):
    if not sorted_vals:
        return 0
    return sorted_vals[min(len(sorted_vals) - 1, int(len(sorted_vals) * q / 100))]


def load_sources(anchor_dir):
    files = sorted(glob.glob(os.path.join(anchor_dir, "source", "*.txt")))
    files += sorted(glob.glob(os.path.join(anchor_dir, "excerpts", "*.txt")))
    return [(os.path.basename(p), open(p, encoding="utf-8").read())
            for p in files]


def anchor_status(anchor_dir):
    """manifest `status` column — any `external` => the strict class."""
    man = os.path.join(anchor_dir, "manifest.md")
    if not os.path.isfile(man):
        return "external"  # no manifest = treat as imported = strict
    col, statuses = None, []
    for ln in open(man, encoding="utf-8"):
        if not ln.strip().startswith("|"):
            continue
        cells = [c.strip() for c in ln.strip().strip("|").split("|")]
        if col is None:
            for i, c in enumerate(cells):
                if c.lower() == "status":
                    col = i
            continue
        if col < len(cells) and not set(cells[col]) <= set("-: "):
            statuses.append(cells[col].lower())
    return "external" if not statuses or any(
        s == "external" for s in statuses) else "own"


def derive(anchor_dir, out_path):
    sources = load_sources(anchor_dir)
    src_only = [(n, t) for n, t in sources if n in
                {os.path.basename(p) for p in
                 glob.glob(os.path.join(anchor_dir, "source", "*.txt"))}]
    if not src_only:
        print("PIN-ANCHOR: no source/*.txt — drop a chapter file first "
              "(the machinery never fetches)")
        return
    rows = []
    for name, text in src_only:
        w = words_of(text)
        sent_lens = sorted(len(words_of(s)) for s in sentences(text))
        para_lens = sorted(len(words_of(p)) for p in paragraphs(text))
        total = max(len(w), 1)
        # dialogue: 「」 + straight/curly double-quoted spans
        dlg = sum(len(words_of(m)) for m in
                  re.findall(r"[「\"“]([^」\"”]+)[」\"”]", text))
        inter = len(re.findall(r"『", text))
        excl = len(re.findall(r"!", text))
        speechless = len(re.findall(r"……|…\s*…", text))
        rhetorical = len(re.findall(r"\?", text))
        conns = {c: len(re.findall(rf"(?:^|\n|\. )\s*{c}\b", text, re.I))
                 for c in ("However", "Suddenly", "At this time",
                           "At this moment", "In fact", "After all",
                           "As expected", "Although")}
        rows.append(f"""### {name} — measured [anchor:{name}]

| metric | value |
|---|---|
| words | {total} |
| sentence mean / p50 / p90 / p99 | {sum(sent_lens)/max(len(sent_lens),1):.1f} / {pct(sent_lens,50)} / {pct(sent_lens,90)} / {pct(sent_lens,99)} w |
| bands <8 · 8–15 · 15–25 · 25+ w | {sum(1 for x in sent_lens if x<8)} · {sum(1 for x in sent_lens if 8<=x<15)} · {sum(1 for x in sent_lens if 15<=x<25)} · {sum(1 for x in sent_lens if x>=25)} |
| paragraph median grain | {pct(para_lens,50)} w/para |
| dialogue share | {dlg*100//total}% of words |
| 『』 interiority marks | {inter} ({inter*1000//total}/1k) |
| exclamations | {excl} ({excl*1000//total}/1k) |
| rhetorical ? | {rhetorical} ({rhetorical*1000//total}/1k) |
| speechless beats (……) | {speechless} |
| connectors | {', '.join(f'{k}×{v}' for k,v in conns.items() if v) or 'none'} |
""")
    body = ("# Anchor fingerprint — derived rows\n\n"
            "> mechanical pass over `source/` — the QUANTIFIED layer.\n"
            "> The qualitative card (named moves) is cited from a\n"
            "> register card/template when one exists — never\n"
            "> duplicated. Regenerate: `anchor_check.py --derive`\n\n"
            + "\n".join(rows))
    if out_path:
        open(out_path, "w", encoding="utf-8").write(body)
        print(f"fingerprint → {out_path}")
    else:
        print(body)


def ngrams(ws, n):
    return {tuple(ws[i:i + n]) for i in range(len(ws) - n + 1)}


def echo(draft_path, anchor_dir, min_n):
    sources = load_sources(anchor_dir)
    if not sources:
        print("   (GATE: ECHO anchor dir empty — nothing to check "
              "against)")
        return
    cls = "FAIL" if anchor_status(anchor_dir) == "external" else "FLAG"
    draft_ws = words_of(open(draft_path, encoding="utf-8").read())
    draft_grams = ngrams(draft_ws, min_n)
    hits = 0
    for name, text in sources:
        shared = draft_grams & ngrams(words_of(text), min_n)
        for g in sorted(shared):
            hits += 1
            print(f"   (GATE: ECHO-{cls} \"{' '.join(g)}\" — {min_n}w "
                  f"run shared with {name})")
    print(f"anchor-echo: {hits} shared-{min_n}gram hit(s), class {cls} "
          f"(sources: {len(sources)})")


def main():
    a = sys.argv[1:]
    if "--derive" in a:
        d = a[a.index("--derive") + 1]
        out = a[a.index("--out") + 1] if "--out" in a else None
        derive(d, out)
    elif "--echo" in a:
        draft = a[a.index("--echo") + 1]
        anchor = a[a.index("--anchor") + 1]
        min_n = int(a[a.index("--min") + 1]) if "--min" in a else ECHO_MIN
        echo(draft, anchor, min_n)
    else:
        print(__doc__)


if __name__ == "__main__":
    main()
