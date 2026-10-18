# Troubleshooting Guide

Common problems and how to fix them.

## Requirements

`tools/chapter-check.sh` and `tools/gate-diff.sh` require **GNU grep** (the
scripts use `\b`/`\s` patterns that BSD grep handles differently — Linux is
fine, macOS needs `brew install grep` and `ggrep` on PATH) and **python3**.

---

## The Forge

### "The forge generated bad options"
- **Ask for more** — say "more options" or "different options" — the forge will generate a new set
- **Be more specific** — tell the forge what direction you want ("darker", "more sympathetic", "less cliché")
- **Mix and match** — pick parts of different options and combine them
- **Go custom** — describe what you want in your own words; the forge will refine it
- **Check the genre** — if the options feel off-genre, the wrong genre may be loaded

### "I don't like any of the options"
- Say "none of these work" — the forge will ask what direction you want and generate new options
- Describe what you're looking for in plain words — the forge will generate options matching your description
- Pick the closest option and modify it — the forge will help you refine it

### "The forge is too slow / too many questions"
- Say "just pick for me" — the forge will make reasonable choices and you can override later
- Say "skip the details" — the forge will generate a quick version with defaults
- Use the chain prompt — after each step, pick the next step and keep moving

---

## The Story Bible

### "The bible is inconsistent"
- Run `/forge` → "Consistency" — it will flag contradictions
- The bible is the source of truth — if the chapter contradicts the bible, the chapter is wrong (unless the bible is outdated)
- If two bible entries contradict each other, fix the bible first — the chapter can't be consistent with an inconsistent bible

### "I can't find something in the bible"
- The bible lives at `novels/<your-novel>/story-bible/` — everything is organized by type
  (characters/, locations/, powers/, etc.)
- Check `story-bible/glossary.md` — all terms are defined there
- Check `story-bible/timeline.md` — all events are chronological
- If it's not in the bible, it doesn't exist yet — create it with the appropriate forge
- Working on the wrong novel? Check `webnovel-forge/.active-novel` — switch with
  `/forge` → "Switch novel"

### "The bible is getting too big"
- That's normal — a 200-chapter novel will have a large bible
- Use chapter summaries for long-range context — don't re-read full chapters
- Use the glossary for terminology — don't re-derive definitions
- The bible is a reference, not a novel — you don't need to read it cover to cover

---

## Chapters

### "The chapter feels flat"
- Run `/forge` → "Story health" — it will diagnose the issue
- Check the emotional arc — does the chapter have a clear emotional journey?
- Check the tension curve — is the chapter too slow or too fast?
- Check the sensory anchors — are there enough specific details?
- Check the turn — is there a pivotal moment that changes everything?

### "The chapter is too long / too short"
- Check the target word count — default is 2,000, range is 1,500-3,000
- If too long: cut scenes that don't serve a purpose, tighten dialogue, remove redundant description
- If too short: add a scene, expand a key moment, add sensory detail, deepen a character moment
- Run `/forge` → "Chapter" (edit) — the editor will help you adjust length

### "The chapter has plot holes"
- Run `/forge` → "Consistency" — it will flag contradictions
- Check the timeline — do the events fit the established chronology?
- Check character knowledge — does anyone know something they shouldn't?
- Check the power system — are the rules followed?

### "The chapter feels disconnected from the story"
- Check the reveal plan — is the chapter revealing information at the right time?
- Check the foreshadowing ledger — is the chapter paying off or planting setups?
- Check the emotional map — does the chapter's emotional arc fit the overall journey?
- Check the arc plan — is the chapter following the planned beats?

---

## Characters

### "A character feels flat"
- Check their emotional matrix — do they have distinct responses to different emotions?
- Check their contradictions — do they have internal conflicts?
- Check their secrets — do they have hidden depths?
- Check their coping mechanisms — do they have realistic ways of dealing with stress?
- Run `/forge` → "Backstory" — give them a history that explains who they are

### "A character is acting out of character"
- Check their character card — are they acting consistently with their established traits?
- Check their emotional matrix — are they responding the way they should?
- Check their growth arc — are they at a point where change is expected?
- If the behavior is intentional (a reveal, a transformation), flag it — otherwise fix it

### "I have too many characters"
- Check screen time — is each major character getting enough chapters?
- Check necessity — does each character serve a purpose? (reveal character, advance plot, build world, create tension)
- Consider merging characters — two minor characters can often be combined
- Consider removing characters — a character who doesn't serve a purpose is dead weight

---

## Plot & Structure

### "The plot is too slow"
- Check the tension curve — is tension rising appropriately?
- Check the hook density — does every chapter end with a hook?
- Check the pacing variety — are there enough fast-paced chapters?
- Consider a time skip — jump to a more intense situation
- Consider a subplot — add a secondary storyline to maintain momentum

### "The plot is too fast"
- Check the rest points — are there enough breathing room chapters?
- Check the emotional variety — are consecutive chapters providing different emotional experiences?
- Check the information flow — is the reader learning too much too fast?
- Consider adding a relief subplot — a lighter storyline to provide contrast

### "I have too many open threads"
- Run `/forge` → "Story health" — it will flag thread issues
- Check the foreshadowing ledger — how many threads are open?
- Resolve or carry forward threads — don't leave them orphaned
- Consider a "cleanup arc" — an arc dedicated to resolving accumulated threads

### "The story feels directionless"
- Check the theme — is the central question being explored?
- Check the arc plan — is the story following a clear structure?
- Check the reveal plan — is information being revealed at the right rate?
- Run `/forge` → "Story health" — it will diagnose the issue

---

## The Optimizer

### "The optimizer isn't finding anything"
- Check session logs — are they being written? (should be automatic after each session)
- Check the log format — are they following the session-logger format?
- Run more sessions — the optimizer needs data to find patterns
- Check the optimization log — has the optimizer already run?

### "The optimizer's suggestions are bad"
- The optimizer is data-driven — if the data is bad, the suggestions will be bad
- Check the session logs — are they accurate?
- The optimizer proposes, you dispose — you don't have to accept every suggestion
- Run the optimizer again after more sessions — more data = better suggestions

---

## General

### "I don't know where to start"
- Run `/forge` → "Getting started" — the onboarding flow will guide you
- For a new novel: bible-init → style-builder → world → characters → theme → arc → chapter
- For an existing novel: novel-import → review → fill gaps → plan next arc

### "I'm stuck"
- Run `/forge` → "Story health" — it will diagnose the issue
- Check the troubleshooting guide — your problem is probably listed
- Ask the forge for help — describe what you're stuck on and it will suggest options

### "The system is too complex"
- You only need `/forge` — everything else is internal
- Start with the basics: character → location → scene → chapter
- Add complexity as you need it — don't try to use everything at once
- The forge will guide you — just answer its questions and pick options
