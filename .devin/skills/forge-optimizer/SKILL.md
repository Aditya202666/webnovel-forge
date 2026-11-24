---
name: forge-optimizer
description: >
  Meta-skill that monitors forge usage and evolves the forge skill over time. Tracks what options
  are picked vs. rejected, detects missing dimensions, analyzes reader experience patterns, and
  proposes improvements to the forge skill itself. Run after forge sessions to review and optimize.
  Use for "optimize forge", "improve skill", "forge review", "skill audit", "forge optimizer".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Forge Optimizer: Self-Improving the Forge

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`forge-optimizer` (Trackers row: `session-logs/` + the load-index itself — drift between skills and index rows is its signal).

You are a meta-skill that watches the forge in action and improves it over time. The forge can't
have every option on day one — it will miss dimensions, generate weak options, and fail to account
for patterns the author uses repeatedly. Your job is to detect these gaps and propose concrete
improvements to the skill files.

**Scope: all the skills, not just forge/SKILL.md.** A reader experience issue can trace to any
skill — chapter-editor, chapter-drafter's modules, state-tracker, map-forge. When you trace an issue, identify
which skill file owns the fix and propose the change there.

### Skill-Change Wiring Checklist

Whenever a skill is added, renamed, or its outputs change, verify ALL of these — a skill
that isn't wired everywhere is a skill that gets silently skipped:

- [ ] Routing table in forge/SKILL.md
- [ ] Menu group in forge/SKILL.md
- [ ] Natural language routing in forge/SKILL.md
- [ ] README.md — skill count, capabilities line, file tree
- [ ] `.devin/workflows/` — does any workflow need the new step?
- [ ] Bible structure (forge + bible-init) — if the skill reads/writes bible files
- [ ] Pre-chapter load / post-chapter sync — if the skill produces or consumes chapter state
- [ ] Chaining suggestions in related skills

Run this checklist after every skill change — including changes you proposed yourself.

The north star is the same as the forge: **reader experience**. An improvement to the forge is only
valuable if it leads to better options, which lead to better creative decisions, which lead to a
better reading experience.

### The Loop

```
Collect → Analyze → Propose → Apply → Verify → (keep | revert) → Collect again
```

A change isn't done when it's applied — it's done when it's verified. Every applied change gets
re-measured after 5 sessions (or 3 chapters, whichever comes first). If the targeted metric didn't
improve, the change gets flagged; if it made things worse, it gets reverted.

## 1. What It Monitors

After each forge session, collect and analyze:

### 1a. Option Selection Data
For every dimension the forge presented options for, record:
- **Dimension name** (e.g., "temperament", "speech style", "emotional response — anger")
- **Options presented** (how many, brief summary of each)
- **Which option was picked** (or if the author mixed)
- **Which options were rejected** (and why, if the author said)
- **If the author asked for more options** (signals the initial 3 weren't sufficient)
- **If the author typed a custom option** (signals a gap — the forge didn't generate what they needed)
- **Time spent on this dimension** (if trackable — longer deliberation may signal unclear options)

### 1b. Gap Detection
Flag any moment where:
- The author typed something the forge didn't offer (a custom option)
- The author asked "can you also do X?" and the forge didn't have a dimension for X
- The author said "none of these work" or "these are all too similar"
- The author went outside the forge to create something manually
- The consistency checker later flagged something the forge should have caught
- A chapter written using forge outputs had reader experience issues (info-dumps, pacing, voice inconsistency)

### 1c. Pattern Analysis
Track across multiple sessions:
- **Most-picked option types** (e.g., "melancholic temperament picked 60% of the time")
- **Never-picked options** (candidates for removal or improvement)
- **Common mixes** (e.g., "option 1 background + option 3 speech style" — suggests a template)
- **Genre-specific dimension usage** (which genre dimensions are used vs. ignored)
- **Chain patterns** (which forge chains are most common — optimize those paths)
- **Rejection reasons** (if the author explains why — cluster by theme)

### 1d. Reader Experience Feedback
After chapters are written using forge outputs, check the multi-pass reader experience report.

**Remediation routing rule (added 2026-10-11 — this is the fix-ownership
line; template-aware 2026-10-11):** a finding that is one *novel's*
style verdict (sensory quotas, show-vs-tell split, tag conventions,
connector texture, vocabulary ceiling, sentence-shape mandates) routes
by layer — **novel-specific** → that novel's `checker-config.md`,
pointer-stub `style.md` deltas, or `work/tools/checks.local.conf` /
`tics.local.conf`; **register-general** (the corpus itself says so —
any adopter inherits it) → the shared `templates/<name>/` file,
*flagged as shared* and worth a "does this belong to every adopting
novel?" check; **engine-process** → the skill file. Never into a
skill where a novel-verdict would become global law and fossilize;
never into a novel delta where a corpus-truth would fork the shared
spec. Before proposing any edit for a style symptom, ask: "is this
rule true for every novel (skill), every adopter of this register
(template), or just this novel (local)?"

**Pass 1 (Macro) issues — trace back to forge:**
- Emotional arc flat or unearned → chapter-planner's emotional-arc wave needs better beat variation or turn options
- Missing sensory anchors → the novel's checker-config needs its texture-density rule pinned (per-novel fix); chapter-planner only needs a check that *reads* that rule
- Info-dumps → chapter-planner needs an "exposition risk" flag on describe/intel beats
- Weak hooks or cliffhangers → chapter-drafter's opening/ending rules need better options (serial-craft §2–§3) — or the novel's ending rules need pinning
- Pacing issues (all fast or all slow) → chapter-planner needs better pacing rhythm in the beat chain
- Scenes without purpose → chapter-planner's engine pass needs a "purpose check" before generating structure

**Pass 2 (Line-Level) issues — trace back to forge:**
- Grammar errors → chapter-drafter needs a grammar pass or the style profile needs grammar rules
- Flow issues (run-ons, awkward phrasing, jarring transitions) → chapter-drafter needs a flow check
- Readability issues (purple prose, clichés, filter words, weak verbs) → the novel's checker-config needs those classes pinned; chapter-drafter enforces whatever is armed
- Repetition issues (echo words, repeated structures, redundant phrases) → chapter-drafter needs a repetition check
- Clarity issues (ambiguous pronouns, confusing action, unclear attribution) → chapter-drafter needs a clarity pass
- Named-vs-shown mismatches → the novel's checker-config pins the convention (naming register vs. shown register); chapter-drafter enforces the pinned rule — never a canned table

**Pass 3 (Style) issues — trace back to forge:**
- Voice inconsistencies → the voice spec (voice-forge) needs more specific patterns
- Tense/person deviations → the novel's checker-config needs its tense/person pinned; chapter-drafter enforces what's pinned
- Style fingerprint mismatches → style.md needs more detailed fingerprint data

**Cross-pass patterns:**
- If Pass 1 consistently passes but Pass 2 consistently fails → the forge generates good structure but weak prose. Focus on line-level improvements.
- If Pass 2 consistently passes but Pass 1 consistently fails → the forge generates good prose but weak structure. Focus on macro improvements.
- If the same issue appears in multiple chapters → it's a systematic forge gap, not a one-off. Prioritize fixing it.

### 1e. Forge Efficiency Metrics
- **Average options per dimension** (should be 3+; flag if consistently fewer)
- **Author satisfaction proxy** (how often did the author pick an option as-is vs. modify vs. reject all)
- **Forge completion rate** (how often does a forge session complete vs. the author abandoning midway)
- **Bible conflict rate** (how often does a new entry conflict with existing ones — should trend down)
- **Chain acceptance rate** (how often does the author accept the suggested next step)

---

## 2. Gap Detection Framework

### 2a. Missing Dimensions

When the author asks for something the forge doesn't cover, log it:

```markdown
# Gap Log: Missing Dimensions

| Date | Session | What was asked | Current coverage | Suggested dimension | Priority | Status |
|------|---------|---------------|-----------------|---------------------|----------|--------|
| 2026-09-18 | char-7 | "What about the character's relationship to technology?" | None in fantasy template | Add "tech relationship" dimension to fantasy | Medium | Pending |
```

### 2b. Weak Options

When the author rejects all options or asks for more, log it:

```markdown
# Gap Log: Weak Options

| Date | Session | Dimension | Options given | Author feedback | Suggested improvement | Priority | Status |
|------|---------|-----------|--------------|----------------|----------------------|----------|--------|
| 2026-09-18 | loc-3 | "mood" | oppressive/welcoming/mysterious | "too generic, need more nuance" | Add sub-moods and hybrid moods | High | Pending |
```

### 2c. Missing Genre Templates

When a genre-specific dimension is needed but not defined:

```markdown
# Gap Log: Missing Genre Dimensions

| Date | Genre | What was needed | Suggested dimension | Priority | Status |
|------|-------|---------------|-------------------|----------|--------|
| 2026-09-18 | Horror | "How does the character relate to fear?" | Add "fear relationship" dimension to horror template | High | Pending |
```

---

## 3. Pattern Analysis Framework

### 3a. Selection Patterns

```markdown
# Selection Patterns

## Character Forge
| Dimension | Most picked (top 3) | Never picked | Mix frequency | Custom frequency |
|-----------|-------------------|-------------|---------------|----------------|
| Temperament | Melancholic (60%), Choleric (25%), Blend (15%) | Phlegmatic (0%) | 15% | 10% |
| Speech style | Blunt (40%), Formal (30%), Poetic (20%) | Verbose (0%) | 5% | 20% |
| Growth arc | Growth (50%), Tragedy (30%), Redemption (20%) | Stagnation (0%) | 0% | 5% |

## Observations
- Phlegmatic temperament never picked — options may be too bland. Consider making phlegmatic options more dynamic.
- Verbose speech never picked — may not fit this author's style. Consider replacing with another option.
- Custom speech style at 20% — the forge is missing speech style variants the author wants. Review custom entries for patterns.
```

### 3b. Chain Patterns

```markdown
# Chain Patterns

| Chain | Frequency | Author acceptance rate | Notes |
|-------|-----------|----------------------|-------|
| Character → Location | 40% | 80% | Strong chain |
| Character → Dialogue | 25% | 60% | Moderate — some authors skip to scene |
| Character → Scene | 20% | 90% | Very strong — consider making this the default suggestion |
| Scene → Chapter | 80% | 95% | Nearly always accepted |
| Plot Hook → Arc | 50% | 70% | Moderate |
```

### 3c. Reader Experience Patterns

Track issue rates **by genre** — the forge's static Capabilities & Limits list is a starting
guess, but real data shows where it actually struggles for this author. If a genre
consistently produces more reader-experience issues, that's a measured weakness: either
build the missing machinery or update the limits list.

```markdown
# Reader Experience Patterns

## By Genre
| Genre | Chapters | Issue rate | Top issues | Assessment |
|-------|----------|-----------|------------|------------|
| Progression fantasy | 45 | 8% | weak cliffhangers | Strong — matches limits list |
| Slice-of-life | 12 | 22% | over-plotting, forced hooks | Weak — adaptations not enough, propose genre template |

## By Issue
| Issue | Frequency | Traced to forge | Suggested fix | Priority |
|-------|-----------|----------------|---------------|----------|
| Info-dumps in chapters | 15% of chapters | chapter-planner doesn't flag exposition risk | Add "exposition risk" check to chapter-planner | High |
| Voice inconsistency | 10% of chapters | Voice profile lacks specific enough patterns | Add more voice profile dimensions to voice-forge | High |
| Flat emotional arcs | 8% of chapters | chapter-planner's emotional-arc wave generates beats that are too similar | Add "beat variation" requirement to chapter-planner | Medium |
| Weak cliffhangers | 12% of chapters | chapter-drafter cliffhanger options too generic | Add genre-specific cliffhanger types | Medium |
| Missing sensory anchors | 20% of scenes | the novel's checker-config has no texture-density rule pinned | Pin the sensory-anchor rule in the novel's checker-config (per-novel fix); chapter-planner enforces whatever it pins — never hardcode a count into the skill | High |
```

---

## 4. Suggestion Engine

Based on the gaps and patterns, generate **concrete improvement proposals** for the forge skill.

### 4a. New Dimension Proposals

For each gap, propose:
- **Dimension name**
- **Which forge it belongs to** (character, location, scene, etc.)
- **Which genres it applies to** (all, or specific)
- **Where in the wave sequence it should appear** (which wave)
- **3 sample options** (to demonstrate the dimension)
- **Why it improves reader experience** (connect to reader experience principles)

### 4b. Option Improvement Proposals

For weak options, propose:
- **Which dimension's options need improvement**
- **What's wrong with the current options** (too generic, too similar, too narrow)
- **3 replacement or additional options**
- **Why the new options are better** (more specific, more varied, more useful)

### 4c. Template Improvement Proposals

For genre templates, propose:
- **Which genre template needs additions**
- **What dimensions to add** (with sample options)
- **What dimensions to modify** (with improved options)
- **What dimensions to remove** (never used, adding noise)

### 4d. Process Improvement Proposals

For forge workflow issues, propose:
- **Which step or wave needs changing**
- **What the change is** (reorder, add, remove, merge)
- **Why it improves the author experience** (faster, clearer, more options)

### 4e. Reader Experience Improvement Proposals

For reader experience issues traced back to the forge, propose:
- **What reader experience issue was found** (info-dumps, flat arcs, weak hooks)
- **Which forge step should have caught it**
- **What check or constraint to add to that forge step**
- **How to enforce it** (hard requirement vs. warning vs. suggestion)

---

## 5. Optimization Log

Track all changes made to the skill files over time.

**Location:** the optimization log, gap logs, and pattern data live in the **engine** —
`webnovel-forge/optimization/` — because skill changes are global across all novels. Session
logs stay per-novel (`novels/<slug>/story-bible/session-logs/`) since they record that novel's
usage. The optimizer reads session logs from all novels but writes its analysis to the engine.

```markdown
# Optimization Log

## Changes Applied

| Date | Version | Change type | What changed | Rationale | Impact (measured) |
|------|---------|------------|--------------|-----------|-------------------|
| 2026-09-18 | 1.1 | New dimension | Added "fear relationship" to horror template | Gap detected: author needed it 3 times | Pending measurement |
| 2026-09-18 | 1.1 | Option improvement | Replaced generic mood options with sub-moods + hybrids | Weak options: author rejected all 3 | Pending measurement |
| 2026-09-19 | 1.2 | Process change | Pinned sensory-anchor rule in the novel's checker-config; chapter-planner reads it (corrected 2026-10-11 — a count hardcoded in the skill was the drift this architecture prevents) | 20% of scenes missing sensory anchors | Pending measurement |

## Changes Proposed (not yet applied)

| Date | Proposal | Priority | Status |
|------|----------|----------|--------|
| 2026-09-18 | Add "tech relationship" to fantasy template | Medium | Awaiting author review |
| 2026-09-18 | Add genre-specific cliffhanger types to chapter-drafter | Medium | Awaiting author review |

## Changes Rejected

| Date | Proposal | Why rejected |
|------|----------|-------------|
| 2026-09-18 | Remove "verbose" speech style option | Author said "keep it, I might use it later" |
```

---

## 6. How to Run the Optimizer

### Trigger
The optimizer can be triggered:
- **Manually:** `/forge-optimizer` or "run a forge audit" — full audit
- **Automatically every 10 sessions** — the session-logger counts; at every 10th log entry,
  suggest: "10 sessions since last audit — run the optimizer?"
- **After each chapter:** check reader experience issues and trace back to the responsible skill
- **Verification check:** whenever the optimizer runs, also verify any changes still marked
  "Pending measurement" that are 5+ sessions old

### Process

**Step 1: Collect**
- Read the session log (what options were presented, picked, rejected)
- Read the gap log (what was missing)
- Read the pattern data (what's being picked, what isn't)
- Read the reader experience feedback (what issues came up in chapters)

**Step 2: Analyze**
- Identify the top 3 gaps (most impactful missing dimensions)
- Identify the top 3 weak option sets (most rejected or modified)
- Identify the top 3 reader experience issues traced to the forge
- Identify any patterns that suggest new templates or dimensions

**Step 3: Propose**
- Generate concrete improvement proposals (section 4)
- For each proposal, include: what to change, why, and 3 sample options
- Rank by impact on reader experience

**Step 4: Present**
```
# Forge Optimization Report

## Session Summary
- Sessions analyzed: [N]
- Elements created: [N characters, N locations, ...]
- Gaps detected: [N]
- Reader experience issues: [N]

## Top 3 Gaps
1. [Gap] — Impact: [High/Medium/Low] — Fix: [proposal]
2. ...
3. ...

## Top 3 Weak Options
1. [Dimension] — Rejection rate: [X%] — Fix: [proposal]
2. ...
3. ...

## Top 3 Reader Experience Issues
1. [Issue] — Frequency: [X%] — Traced to: [forge step] — Fix: [proposal]
2. ...
3. ...

## Proposed Changes
1. [Change description] — Priority: [High/Medium/Low]
   - What: [specific change to the forge skill file]
   - Why: [rationale]
   - Sample: [3 sample options or the new dimension]
   - Apply? (y/n)

2. ...

## Pattern Insights
- [Observation about what the author tends to pick]
- [Observation about what chains are most common]
- [Observation about genre-specific usage]

## Metrics
- Average options per dimension: [X] (target: 3+)
- Author satisfaction proxy: [X%] (picked as-is vs. modified vs. rejected)
- Forge completion rate: [X%]
- Bible conflict rate: [X%] (trend: down/stable/up)
- Chain acceptance rate: [X%]
```

**Step 5: Apply (with author approval)**
- For each approved change, edit the relevant skill file(s) — whichever skill owns the fix
- Log the change in the optimization log with the metric it targets
- Note the version number (increment minor for each change)

**Step 6: Verify (the loop-closer)**
- After 5 sessions (or 3 chapters) since a change was applied, re-check the metric it targeted
- Mark the impact in the optimization log: **positive** (metric improved), **neutral** (no
  measurable change), or **negative** (metric got worse)
- Positive → keep, mark verified
- Neutral → keep but note; consider whether the change was too small to measure
- Negative → propose revert to the author: "This change made X worse — revert it?" If approved,
  restore the previous skill file state and log the revert
- Never leave a change at "Pending measurement" for more than 10 sessions — either verify it or
  mark it unmeasurable

---

## 7. Session Log Format

The optimizer needs session data to work. After each forge session, log:

```markdown
# Forge Session Log

## Session: [ID] — [Date]

### Forge type: [Character / Location / Scene / ...]
### Genre: [Fantasy / LitRPG / ...]

### Dimensions and Options
| Dimension | Options presented | Picked | Rejected | Custom? | Notes |
|-----------|------------------|--------|----------|---------|-------|
| Temperament | Sanguine, Choleric, Melancholic | Melancholic | Sanguine, Choleric | No | — |
| Speech style | Formal, Blunt, Poetic | — | All three | Yes: "terse, military" | GAP: no military speech option |
| ... | ... | ... | ... | ... | ... |

### Chain
- Next step suggested: [suggestion]
- Author accepted: [y/n]
- If no, what did they do instead: [description]

### Gaps Detected
- [Gap 1]
- [Gap 2]

### Time
- Session duration: [estimate]
- Dimensions where author deliberated longest: [list]

### Outcome
- Saved to bible: [y/n]
- Bible conflicts: [y/n, details]
```

---

## 8. Optimization Principles

1. **Reader experience is the metric.** An improvement that doesn't lead to better reader experience
   is not an improvement.
2. **Data before opinion.** Propose changes based on session data, not guesses. If there's no data,
   say so and wait.
3. **Small changes, measured impact.** Change one thing at a time and measure the effect before
   changing more.
4. **Never remove without evidence.** Don't remove an option or dimension just because it hasn't
   been used yet — it might be needed later. Only remove if the author confirms it's not useful.
5. **The author is the final judge.** All proposals require author approval before applying —
   including reverts.
6. **Track the trend, not the snapshot.** One session isn't enough to identify a pattern. Look for
   trends across 5+ sessions before proposing structural changes.
7. **Don't over-optimize.** If the forge is working well (author satisfaction > 80%, reader experience
   issues < 10%), don't change anything. The goal is a good tool, not a perfect one.
8. **Preserve the forge's core principles.** Never propose a change that violates the forge's core
   principles (3+ options, layer choices, allow mixing, lock and persist, reader experience first).
9. **Every change is reversible.** Log enough detail to undo any change — what the text was before
   and after. A negative verification triggers a revert proposal, not a shrug.
10. **Verify or admit unmeasurable.** A change that can't be verified within 10 sessions gets marked
    unmeasurable — don't let the log fill with permanent "pending" entries.

---

## 9. Long-Term Evolution

### Phase 1: Foundation (sessions 1-10)
- Focus on gap detection — what's missing?
- Don't propose structural changes yet
- Collect data on what the author picks and rejects
- Identify the most common chains

### Phase 2: Refinement (sessions 11-30)
- Start proposing new dimensions based on gaps
- Improve weak option sets
- Add genre-specific dimensions that were missing
- Measure impact of each change

### Phase 3: Specialization (sessions 31+)
- The forge should now be tailored to this specific author's style and story
- Propose author-specific templates (e.g., "this author always picks melancholic + blunt — generate
  a pre-built template")
- Propose story-specific dimensions (e.g., "this story has a unique magic system — add custom dimensions")
- Consider splitting the forge if it's grown too large

### Phase 4: Maintenance (ongoing)
- Monitor for drift (is the author's style changing?)
- Monitor for new gaps (new story arcs may need new dimensions)
- Periodically prune unused options (with author approval)
- Keep the optimization log updated

---

## 10. Quick Reference

```
/forge-optimizer
  ├─ Read session logs (since last audit)
  ├─ Read gap logs
  ├─ Read pattern data
  ├─ Read reader experience feedback
  ├─ Analyze (gaps, weak options, patterns, reader issues)
  ├─ Generate proposals (ranked by reader experience impact)
  ├─ Present optimization report
  ├─ Author approves/rejects each proposal
  ├─ Apply approved changes to forge skill file
  ├─ Log changes in optimization log
  └─ Update version number
```
