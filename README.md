# PM COS — Product Manager Operating System

> "Hey, how are you being so effective as a product manager? Tell me your secret."

**The secret:** I turned my IDE into a second brain and full-stack PM operating system. This repo is the template for that system — a persistent OS for everything you do as a product manager.

**[See the 2-minute pitch →](presentation/index.html)** *(open in your browser for a slide-by-slide walkthrough)*

---

## The Architecture

The system has three layers:

```
┌─────────────────────────────────────────────────────────┐
│  CONTEXT (Long-term Memory)                             │
│  Curated knowledge the AI reads at every conversation   │
│  ├── Organizational/  (org structure, goals, strategy)  │
│  ├── Products/        (vision, specs, metrics, arch)    │
│  └── Personal/        (style guides, frameworks, wins)  │
├─────────────────────────────────────────────────────────┤
│  WORK-IN-PROGRESS (Active Workspace)                    │
│  Live work: drafts, meeting notes, tickets, prototypes  │
│  Promoted to Context/ when ready                        │
├─────────────────────────────────────────────────────────┤
│  SKILLS & AUTOMATION (Workflow Layer)                    │
│  Repeatable workflows the AI executes end-to-end        │
│  ├── Meeting notes → context enrichment                 │
│  ├── Feature spec generation                            │
│  ├── Jira ticket creation in your style                 │
│  ├── Visual/presentation prompt generation              │
│  └── Auto-commit & sync scripts                         │
└─────────────────────────────────────────────────────────┘
```

### Why This Works

Most PMs context-switch between 8 tools and re-explain themselves every time. With this system, you context-switch between *conversations* with an agent that already knows your products, your team, your style, and your history.

The compounding effect is massive:
- Every spec you write makes the next one faster
- Every meeting note enriches future conversations
- The AI gets more useful the more you use it

It's the difference between having a new intern every day versus having a senior chief of staff who's been with you for a year and has perfect recall.

---

## Quick Start (30 minutes)

### 1. Clone and open

```bash
git clone https://github.com/YOUR_USERNAME/pm-cos-template.git my-pm-cos
cd my-pm-cos
```

Open in your AI-enabled IDE (Cursor, Windsurf, VS Code + Copilot).

### 2. Ask the AI

Type in chat:

> "Read GETTING_STARTED.md and help me set up my context."

The AI will walk you through filling in your organizational, product, and personal context — step by step.

### 3. Try your first generation

Once you've filled in even basic context, try:

- "Write meeting notes from this transcript: [paste]"
- "Create a Jira ticket for [describe feature]"
- "Draft a feature spec for [describe capability]"

---

## The Core Workflow Loop

1. **You talk, the AI does.** Say "write a feature spec for rollback" and it reads your product context, architecture docs, and existing specs — then produces a full spec in your team's format.

2. **Everything compounds.** Meeting notes get processed into context updates. Customer feedback gets logged. Decisions get linked back to specs. The knowledge base grows with every interaction.

3. **Style is encoded, not repeated.** Your Jira tickets, emails, Slack messages, and meeting summaries all come out in *your* voice because the style guides are baked into the system.

4. **One context, infinite outputs.** The same product context generates specs, status updates, onboarding docs, stakeholder emails, and presentations — all grounded in your actual data.

---

## What's Included

| Component | Purpose |
|-----------|---------|
| `AGENTS.md` | The brain — tells the AI how to operate in this workspace |
| `Context/` | Long-term memory (templates with fill-in prompts) |
| `Work-in-Progress/` | Active workspace for live drafts |
| `.cursor/skills/` | 5 reusable workflow skills |
| `Context/Personal/Style/` | Style guides for consistent output |
| `scripts/daily-sync.sh` | Auto-commit your work daily |
| `GETTING_STARTED.md` | AI-guided onboarding walkthrough |
| `presentation/index.html` | Slide deck explaining the system (open in browser) |

### Included Skills

| Skill | What It Does |
|-------|-------------|
| `meeting-notes` | Transcripts → structured notes → Outlook-ready copy → context enrichment |
| `jira-ticket` | Prompt or doc → formatted Jira ticket with feasibility review |
| `feature-spec` | Feature idea → full spec following your template |
| `context-enhancer` | Extract decisions/data from meetings and update your knowledge base |
| `visual-design` | Concept → image generation prompt with your brand standards |

---

## Comparison

| Feature | ChatGPT/Chat | ChatGPT Projects | This System |
|---------|:---:|:---:|:---:|
| Context Storage | Chat history | Static uploads | **Living files** |
| Portability | None | Vendor-locked | **Git, any IDE** |
| Editability | Can't edit | Limited | **Full control** |
| Reusability | One-off | Per project | **One context, infinite outputs** |
| Version Control | No | No | **Yes (Git)** |
| Collaboration | Share chat | Share project | **Share repo** |
| Custom Workflows | No | No | **Skills & automation** |
| Compounds Over Time | No | Barely | **Yes** |

---

## Directory Structure

```
pm-cos-template/
├── README.md                    # You are here
├── GETTING_STARTED.md           # AI-guided setup walkthrough
├── AGENTS.md                    # Agent instructions (the brain)
├── Context/
│   ├── _index.md                # Master index (AI reads this first)
│   ├── log.md                   # Operations log (auto-maintained)
│   ├── Organizational/
│   │   └── _template.md         # Org structure, goals, strategy
│   ├── Products/
│   │   └── [your-product]/
│   │       ├── _template.md     # Vision, users, metrics, architecture
│   │       └── Feature-Specs/
│   │           └── _template.md # Spec format template
│   └── Personal/
│       ├── Profile/_template.md # Resume, background
│       ├── Style/               # Output style guides
│       ├── Frameworks/          # PM mental models
│       └── Achievements/        # Win stories, reviews
├── Work-in-Progress/            # Active work (starts empty)
├── .cursor/
│   ├── rules/                   # IDE-specific rules
│   └── skills/                  # Reusable AI workflows
├── presentation/
│   └── index.html               # Slide deck explaining the system
└── scripts/
    └── daily-sync.sh            # Auto-commit & push
```

---

## Tips for Success

**Start messy, refine later.** Don't try to create the perfect structure on day one. Fill in one product, try a generation, see what's missing, iterate.

**Dictation is your secret weapon.** Talk-to-text is the fastest way to build context. LLMs excel at turning speech into structured content.

**Promote aggressively.** When a Work-in-Progress doc is stable, move it to Context/. The more the AI knows, the better it gets.

**Encode your style early.** Spend 10 minutes writing your email/Slack/Jira style guide. Every output after that saves you editing time.

---

## Requirements

- An AI-enabled IDE: [Cursor](https://cursor.sh), [Windsurf](https://codeium.com/windsurf), VS Code + GitHub Copilot, or similar
- Git (for version control and sync)
- Comfort editing Markdown files (it's just text with headers)

---

## License

MIT — use it, fork it, share it, make it yours.
