---
name: cognitive-quiz
description: >-
  Generate a short multiple-choice quiz about code changes made during the
  session. Reduces cognitive debt by testing the user's understanding. Use when
  the user accepts a post-task quiz offer, says /brain-check, or asks to be quizzed.
---

# Cognitive Quiz

## 1. Gather Context

Collect what was done in the session:

1. Run `git diff HEAD~1` (or broader if multiple commits) to see actual changes
2. Review the todo list for completed tasks
3. Note key files, patterns, libraries, and design decisions involved

## 2. Generate Questions

Produce **3 to 5 questions**, mixing at least 2 of these 4 types:

### Type A — "What does this do?"

Show a real snippet (5-15 lines) from the changes. Ask what it does.
Pick non-obvious logic: middleware, transforms, queries, hooks — not imports or boilerplate.

### Type B — "Why this choice?"

Ask why a specific pattern, library, or architecture decision was made over alternatives.
Provide plausible alternative approaches as wrong answers.

### Type C — "What would break if...?"

Pose a hypothetical: what happens if a specific line, guard, or config is removed/changed?
Tests understanding of dependencies and side effects.

### Type D — "Predict the output"

Show a snippet with a concrete input/scenario. Ask what the result would be.
Pick logic with conditionals, mappings, or transformations — not trivial returns.

## 3. Format

Present questions **one at a time**, in this format:

```
**Question 1/N** (Type A)

<code snippet if applicable>

What does this middleware do?

  a) Validates JWT tokens and attaches user to request
  b) Logs all incoming requests to the database
  c) Rate-limits API calls per IP address
  d) Redirects unauthenticated users to login page

Your answer?
```

Rules:
- 4 options per question, lettered a) through d)
- Exactly one correct answer
- Wrong options must be plausible (relate to the actual codebase/stack)
- Shuffle correct answer position across questions
- Match the conversation language; default to English

## 4. Feedback

After each answer, respond immediately:

**Correct:**
> Correct! [1-sentence explanation of why]

**Incorrect:**
> Not quite — the answer is **b)**. [1-sentence explanation + reference to the relevant file/line]

Do NOT batch answers. Wait for the user's response before moving to the next question.

## 5. Recap

After the last question, display:

```
**Quiz complete!** Score: X/N

[If X < N]
Areas to revisit:
- <file:line> — <brief topic of missed question>
```

If perfect score, just congratulate briefly.

## 6. Save to Memory Bank

After the recap, save a learning card to `~/.cursor/skills/brain-refresh/memory.json`.

1. Read the existing memory bank file (create it with `{ "last_refresh_date": null, "cards": [] }` if missing)
2. Build a new card:

```json
{
  "id": "<YYYY-MM-DD>_<short-slug>",
  "created": "<today ISO date>",
  "project": "<project name or workspace path>",
  "summary": "<1-2 sentence task description>",
  "concepts": ["<key pattern>", "<library used>", "<design decision>"],
  "key_files": ["<path/to/main/file.ts>"],
  "context": "<2-3 sentences: what was built, how it works, key decisions — enough to generate varied questions later without reading code>",
  "level": 0,
  "next_review": "<tomorrow ISO date>",
  "history": []
}
```

3. Append the card to `cards` array and write the file back
4. Inform the user: "Saved to brain-refresh — you'll be asked about this tomorrow."
