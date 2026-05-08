# Jira Ticket Style Guide

## Purpose

This guide defines the structure, formatting, and content rules for Jira tickets. All tickets must be ready for direct use, follow consistent hygiene standards, and represent a single engineer's deliverable completable within 5 working days.

---

## Configuration

<!-- CUSTOMIZE: Set your project defaults here -->

| Setting | Value |
|---------|-------|
| Default Project | [YOUR_PROJECT_KEY] |
| Default Epic | [YOUR_EPIC_KEY] |

### Your Squad Tags

<!-- Define your team's squad prefixes. Examples below — edit to match your org. -->

| Tag | Squad |
|-----|-------|
| `[BE]` | Backend |
| `[FE]` | Frontend |
| `[API]` | API |
| `[UI]` | UI |
| `[QA]` | QA |
| `[Ops]` | Ops |
| `[Design]` | Design |
| `[Product]` | Product |

---

## Mandatory Output Format

Every Jira ticket must use this structure:

```markdown
**Title:** [Squad] Location: Verb + Object

**Category:** Story | Bug | Task

**Description:**
[Context + scope, user story format when applicable]

**Steps:**
[Bug: steps to reproduce. Story/Task: high-level steps or "N/A"]

**Acceptance Criteria:**
- [ ] [Testable criterion 1]
- [ ] [Testable criterion 2]

**Why Important:** [ONE sentence — business/technical value]
```

---

## Field Rules

### Title
- **Format:** `[Squad] Location: Verb + Object`
- **Hard cap:** ~8-10 words after the squad prefix (under 60 characters total)
- The **Location** is the product surface or system component
- The **Verb + Object** is a concise action phrase

**Rules:**
- No parenthetical examples
- No implementation-method words unless they describe the user-visible feature
- No "why" clauses — the title is WHAT, not WHY
- Describes what will be done, not how

| Bad | Good |
|-----|------|
| `[BE] Implement retry service with exponential backoff for payment failures` | `[BE] Payment service: Add retry logic` |
| `[FE] Surface error reasons (e.g., timeout) in the detail view` | `[FE] Detail view: Show error reasons` |
| `[BE] Create archive-based wave modification API` | `[BE] Wave API: Enable mid-flight editing` |

### Description
- Clear explanation of the task or issue
- Include context and scope
- Use user story format when applicable: "As a [role], I want [capability], so that [benefit]."
- Do not include acceptance criteria here

### Steps
- **Bugs:** Steps to reproduce
- **Stories/Tasks:** High-level implementation steps or "N/A"
- Use numbered steps if present
- If unknown: `[Placeholder: steps to be confirmed]`

### Acceptance Criteria
- Defines the Definition of Done
- Must be testable and unambiguous
- **Prefer 1-2 bullets; maximum of 3**
- If you need more than 3, consider splitting the ticket
- Use checklist-style bullets (`- [ ]`)

### Why Important
- **One sentence only**
- Business, operational, or technical value
- No repetition of the description

---

## Key Rules

1. **One ticket = one engineer's deliverable**
2. **Completable within 5 working days** — if larger, show warning and suggest breakdown
3. **Never invent missing details** — use placeholders: `[Placeholder: API name]`
4. **Oversized work warning** — if work exceeds 5 days, prepend: "This story may need to be broken down into smaller tickets."

---

## Example

**Title:** [BE] Payment service: Add retry logic

**Category:** Story

**Description:**
As a user, I want failed payments to automatically retry so that temporary network issues don't block my purchase.

Current behavior: payment fails immediately on first network error. Expected: retry up to 3 times with backoff.

**Steps:** N/A

**Acceptance Criteria:**
- [ ] Failed payments retry up to 3 times with exponential backoff
- [ ] Users see "retrying..." status during retry attempts

**Why Important:** Reduces failed transactions due to transient errors, improving conversion rate.
