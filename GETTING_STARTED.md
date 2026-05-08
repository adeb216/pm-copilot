# Getting Started

Welcome to your PM Copilot. This guide walks you through setting up your knowledge base so the AI can help you effectively.

**Time required:** 20-30 minutes for initial setup. You can always add more later.

---

## How This Works

This workspace is organized into three areas:

1. **Context/** — Your long-term memory. The AI reads this at the start of every conversation.
2. **Work-in-Progress/** — Where active work lives (drafts, notes, tickets).
3. **Skills** — Reusable workflows the AI can run for you.

The more context you provide, the better the AI performs. But you don't need everything on day one — start with one product and expand from there.

---

## Step 1: Organizational Context (5 minutes)

Open `Context/Organizational/_template.md` and fill in the basics:

- **Your company/team name** and what they do
- **Current goals or OKRs** (even a rough bullet list helps)
- **Org structure** — who do you report to, who are your stakeholders?

Don't overthink it. A few sentences per section is enough to start.

**Quick way:** Dictate it. Open your AI chat and say:
> "I'm going to tell you about my org. Write it into Context/Organizational/_template.md for me."

Then just talk. The AI will structure it.

---

## Step 2: Product Context (10 minutes)

Open `Context/Products/[your-product]/_template.md` and fill in:

- **Product name** and one-sentence description
- **Who uses it** (personas or team names)
- **Current state** — what's live, what's being built
- **Key metrics** (if you know them)

Rename the `[your-product]` folder to your actual product name.

If you manage multiple products, duplicate the folder structure for each.

**Pro tip:** If you have existing docs (PRDs, one-pagers, architecture diagrams), paste their content into the relevant sections. The AI will reference them in future conversations.

---

## Step 3: Personal Style (5 minutes)

This is what makes the AI sound like *you* instead of generic AI.

Open the style guides in `Context/Personal/Style/` and fill in at least one:

- **`meeting-summary.md`** — How you format meeting recaps (a template is pre-filled)
- **`jira.md`** — Your Jira ticket format and conventions
- **`email.md`** — Your email tone and structure
- **`slack.md`** — How you write in Slack (formal vs. casual)

Start with whichever output you generate most often. You can always add more later.

---

## Step 4: Update the Index

Open `Context/_index.md` and update it to reflect what you've filled in. This is the table of contents the AI reads first — if something isn't listed here, the AI won't know to look for it.

---

## Step 5: Try Your First Generation

You're ready. Try one of these:

### Meeting Notes
Paste a transcript or rough notes and say:
> "Create meeting notes from this."

The AI will use your meeting-summary style guide to produce formatted, skimmable notes.

### Jira Ticket
Describe what you want to build and say:
> "Create a Jira ticket for this."

The AI will use your Jira style guide to produce a properly formatted ticket.

### Feature Spec
Describe a capability and say:
> "Write a feature spec for this."

The AI will use your product context and spec template to produce a full spec.

---

## What Happens Next

As you work, the system compounds:

1. **Meeting notes** get processed into context updates (new decisions, action items, requirements flow back into your knowledge base)
2. **Feature specs** reference your existing context automatically
3. **The operations log** (`Context/log.md`) tracks every change, giving you session-to-session continuity

### Promoting Work to Context

When a Work-in-Progress doc is stable and represents long-term knowledge:
1. Move it to the appropriate folder in `Context/`
2. Update `Context/_index.md` to include it
3. The AI will log the change automatically

---

## Tips

- **Dictation is the fastest way to build context.** Talk to your AI, let it structure your words.
- **Start with one product.** Don't try to fill everything on day one.
- **Messy is fine.** The AI can work with rough notes. You can refine later.
- **Check the skills.** Type "What skills do you have?" to see available workflows.
- **The more you use it, the better it gets.** Every interaction is an opportunity to enrich your context.
