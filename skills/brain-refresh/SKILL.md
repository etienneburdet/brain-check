---
name: brain-refresh
description: >-
  Spaced repetition review of past coding tasks. Reads the memory bank, finds
  due learning cards, generates varied questions by level, and updates card
  progression. Use when the user accepts a brain-refresh offer or says
  /brain-refresh.
---

# Brain-Refresh

## 1. Load Due Cards

1. Read `~/.cursor/skills/brain-refresh/memory.json`
2. Filter cards where `next_review <= today` and `level < 3`
3. Sort: overdue first (oldest `next_review`), then lowest `level`, then oldest `created`
4. Cap at **10 questions** total for the session (1-2 questions per card)
5. If no cards are due, tell the user and stop

## 2. Question Angle by Level

Vary question style based on the card's current level to test progressively deeper understanding:

### Level 0 → 1 (1-day review): Direct recall

Use **Type A ("What does this do?")** or **Type B ("Why this choice?")**
Focus on: can the user recall what was built and the basic intent?

Generate questions using the card's `summary`, `concepts`, and `context` fields.

### Level 1 → 2 (1-week review): Deeper understanding

Use **Type C ("What would break if...?")** or **Type B ("Why this choice?")**
Focus on: does the user understand dependencies, trade-offs, side effects?

Reference the card's `key_files` and `concepts` to craft hypotheticals.

### Level 2 → 3 (1-month review): Connections and application

Use **Type D ("Predict the output")** or **Type C ("What would break if...?")**
Focus on: can the user reason about the code's behavior in novel scenarios?

Combine knowledge from the card's `context` with plausible real-world inputs.

## 3. Format

Same format as brain-check — one question at a time:

```
**Review 1/N** — <card summary> (level <X>)

<question text>

  a) ...
  b) ...
  c) ...
  d) ...

Your answer?
```

Rules:
- 4 options per question, lettered a) through d)
- Exactly one correct answer
- Wrong options must be plausible and relate to the card's project/stack
- Shuffle correct answer position across questions
- Match the conversation language; default to English

## 4. Feedback

After each answer, respond immediately:

**Correct:**
> Correct! [1-sentence explanation]

**Incorrect:**
> Not quite — the answer is **X)**. [1-sentence explanation referencing the card's key files]

Do NOT batch answers. Wait for the user's response before the next question.

## 5. Update Cards

After all questions are answered, update each reviewed card:

**Correct answer:**
- `level` += 1
- `next_review` = today + interval for new level:
  - Level 1 → next review in **7 days**
  - Level 2 → next review in **30 days**
  - Level 3 → `next_review` = null (graduated)
- Append to `history`: `{ "date": "<today>", "correct": true, "level_at_time": <old level> }`

**Incorrect answer:**
- `level` = 0
- `next_review` = tomorrow
- Append to `history`: `{ "date": "<today>", "correct": false, "level_at_time": <old level> }`

Then set `last_refresh_date` to today and write the file back.

## 6. Recap

```
**Brain-refresh complete!** Score: X/N

Progressed:
- "<card summary>" — level <old> → <new> (next review: <date>)

Reset:
- "<card summary>" — back to level 0 (review tomorrow)

[If any cards graduated]
Graduated (mastered):
- "<card summary>"
```

If all correct, add a short congratulation. If any were reset, encourage revisiting the listed files.
