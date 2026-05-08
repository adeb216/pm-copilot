# Visualization Style Guide

## Purpose
Define your brand standards for AI-generated images and presentation visuals. This ensures consistent, professional output from image generation tools (Gemini, DALL-E, Midjourney, etc.).

---

## Configuration

<!-- CUSTOMIZE: Replace with your brand colors and fonts -->

### Brand Palette

| Role | Color | Hex |
|------|-------|-----|
| Primary (60%) | [e.g., White] | [e.g., #FFFFFF] |
| Secondary (30%) | [e.g., Navy] | [e.g., #041F41] |
| Accent (10%) | [e.g., Green] | [e.g., #06F27B] |

### Typography
- **Primary font:** [e.g., "Inter", "Bogle", "SF Pro"]
- **Headers:** Bold, large
- **Body:** Regular weight, clear hierarchy

---

## The 60-30-10 Rule

Apply your brand colors in this ratio:
- **60%** — Background/primary (breathing room)
- **30%** — Secondary (containers, headers, structure)
- **10%** — Accent (highlights, CTAs, key data points)

This prevents visuals from looking cluttered or off-brand.

---

## Layout Patterns

Use one of these 5 patterns for any visualization:

### 1. Process Flow / Pipeline
- Horizontal left-to-right progression
- Rounded containers for each stage
- Directional indicators (chevrons, arrows) between stages
- Best for: workflows, deployment pipelines, onboarding steps

### 2. Roadmap / Timeline
- Horizontal timeline with quarter/month markers
- Items anchored to time periods
- Status indicators (done/in-progress/planned)
- Best for: quarterly plans, release schedules, milestones

### 3. Metrics / KPI Summary
- Large hero numbers with labels
- Comparison indicators (up/down arrows, percentages)
- Minimal supporting text
- Best for: dashboards, survey results, performance reviews

### 4. Comparison / Before-After
- Two-column or side-by-side layout
- Clear visual distinction between states
- Highlight the delta/improvement
- Best for: problem/solution, current/future state, A/B results

### 5. Feature / Icon Grid
- Grid of icon + label + short description
- Consistent card sizing
- 3-6 items per visual
- Best for: capability overviews, feature lists, team structures

---

## Prompt Template

When generating image prompts, use this structure:

```
[ONE SENTENCE: Main message / key takeaway]

SUBJECT: [Detailed description of what the visualization shows]

STYLE: Corporate presentation, [your brand], [tone: confident/trustworthy/progressive]
TYPOGRAPHY: [Your font], bold headers, clear type hierarchy
BACKGROUND: [Your 60% color] background; [Your 30% color] header with contrasting text
COLORS: 60% [primary], 30% [secondary], 10% [accent] for highlights
LAYOUT: [Selected pattern from above]
FOCAL POINT: [What should draw the eye first]

INCLUDE: [Specific elements — icons, labels, data points]
AVOID: Full dark backgrounds, 3D effects, neon colors, cartoon style, clutter, accent color as body text

QUALITY: High resolution, crisp edges, executive presentation ready
```

---

## Word Choice for Prompts

Avoid generic AI prompt vocabulary. Use specific, evocative language:

| Generic | Distinctive |
|---------|-------------|
| "clean design" | "crisp geometry with deliberate negative space" |
| "professional" | "boardroom-ready, polished, authoritative" |
| "modern" | "contemporary minimalist with subtle dimensionality" |
| "shows data" | "data rendered as ascending bar monuments" |
| "flowchart" | "orchestrated sequence with directional momentum" |
| "arrows" | "tapered chevrons" or "velocity indicators" |
| "connected" | "tethered by fine hairlines" or "linked via luminous threads" |

**Techniques:**
- Metaphors: "pipeline stages like dominoes in sequence"
- Texture: "matte fields", "softly beveled edges"
- Motion: "cascading progression", "funneling toward completion"
- Spatial: "floating above a subtle drop shadow"
- Contrast: "dense information clusters against breathing room"

---

## Avoid

- Full dark/black backgrounds (hard to project)
- 3D effects or excessive gradients
- Neon or saturated colors outside your palette
- Cartoon or clip-art style
- Using your accent color as body text (readability)
- Cluttered compositions — embrace white space
