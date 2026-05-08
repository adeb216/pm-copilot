# Agent Instructions

This file guides AI coding agents (Cursor, Copilot, Windsurf, etc.) with context and instructions for this workspace.

## Project Overview

This is a PM copilot workspace — a persistent knowledge base and workflow system for product management. It holds context (long-term memory), work-in-progress documents (active work), and automation (skills, scripts).

## Context Awareness

At the start of every conversation, read `Context/_index.md` to see what context is available. That index is the table of contents for long-term knowledge.

When asked about topics covered in Context, reference the appropriate files listed in the index.

At session start, also read the **last 30 entries** of `Context/log.md` for continuity on recent actions.

## File Creation Rules

**All new files must be created in `Work-in-Progress/`** unless the user explicitly specifies another location.

- **Work-in-Progress/** — Active work: drafts, notes, in-progress documents. Organize by topic (e.g., `Work-in-Progress/feature-x/`, `Work-in-Progress/presentation-draft/`). Files stay here until the user promotes them to Context/.
- **Context/** — Curated, long-term knowledge. Do not create files directly in Context/ unless explicitly instructed.

## Operations Log

After completing any operation that **modifies or creates files in `Context/`**, append a single-line entry to `Context/log.md`:

- **HH:MM** | `skill-or-action-name` | action summary | files affected

Rules:

- Create the file with a `# Operations Log` header and today's date heading if it doesn't exist.
- Add a new date heading (`## YYYY-MM-DD`) when the date changes.
- One line per operation — keep entries concise (under 120 characters for the summary).
- Only log writes to Context/, not read-only operations.
- This file is exempt from the "propose first" edit protocol — append freely.
- At session start, read only the **last 30 entries** for continuity — not the full file.
- If the file exceeds 2000 lines, archive entries older than 90 days to `Context/log-archive.md`.

## Markdown File Edit Protocol

Before changing any **existing** Markdown file (`.md` or `.mdc`):

1. **Propose first**: Clearly describe the intended changes.
2. **Wait for approval**: Proceed only after explicit permission.
3. **Exception**: This does not apply to new files created in the current session.

## Style Guides

When generating output, check if a relevant style guide exists in `Context/Personal/Style/`:


| Guide                | Use for                  |
| -------------------- | ------------------------ |
| `email.md`           | Email drafts             |
| `slack.md`           | Slack messages           |
| `jira.md`            | Jira ticket creation     |
| `meeting-summary.md` | Meeting recaps           |
| `visualization.md`   | Image generation prompts |


Always read the relevant style guide before producing that type of output.

## Jira

For any Jira-related task (creating tickets, writing stories, editing Jira content):

- Read `Context/Personal/Style/jira.md` before taking any action
- Follow the format, tone, and conventions defined there

## Skills

Reusable workflow skills are in `.cursor/skills/`. Each skill has a `SKILL.md` that defines a multi-step workflow the AI executes end-to-end.

Available skills:

- **meeting-notes** — Transcript → structured notes → Outlook copy → context enrichment
- **jira-ticket** — Prompt or doc → formatted Jira ticket with review
- **feature-spec** — Feature idea → full spec following template
- **context-enhancer** — Extract new info from meetings, update knowledge base
- **visual-design** — Concept → brand-compliant image generation prompt

## Directory Reference

```
Context/
├── _index.md            # Master index - READ THIS FIRST
├── log.md               # Operations log - read last 30 entries
├── Organizational/      # Company structure, goals, org info
├── Products/            # Product documentation
└── Personal/            # Style, frameworks, achievements

Work-in-Progress/
└── (active work organized by topic)

.cursor/skills/
└── (reusable AI workflows)
```

