# Pirate Skills

AI-powered landing page generator for Claude Code. Paste a URL, get a professional landing page in 2 minutes.

Built on 16 versions of battle-tested conversion copywriting rules (81/81 blind test accuracy). Not generic AI copy. Opinionated, specific, and trained on principles from leading marketing copywriters.

**Current version: 0.9.1** · [Changelog](CHANGELOG.md)

## What it does

Three modes. Positioning comes first, and mock and variations build on what it saves:

1. **Positioning** (`/piratepage positioning`): paste your URL. It scrapes your site, pre-fills 9 positioning questions, you confirm or refine, and it saves the result to `piratepage.json`.
2. **Mock** (`/piratepage mock [type]`): generates a landing page as a single HTML file from that positioning and opens it in your browser.
3. **Variations** (`/piratepage variations`): writes 5 tone options for a copy section (hero, pain, features, CTA, …) in *your own codebase* and adds a picker toolbar so you can compare them live.

`/piratepage` with no arguments picks the right mode: positioning first if there's no `piratepage.json` yet.

The output is a real landing page with Tailwind CSS styling, proper section structure, and copy that passes the swap test (could a competitor use this headline? if yes, it rewrites automatically).

## Install

```bash
curl -sSL https://raw.githubusercontent.com/wesoudshoorn/pirate-skills/main/install.sh | bash
```

Or manually:

```bash
git clone https://github.com/wesoudshoorn/pirate-skills.git ~/.claude/skills/piratepage
mkdir -p ~/.claude/skills/piratepage-gallery
ln -s ~/.claude/skills/piratepage/GALLERY.md ~/.claude/skills/piratepage-gallery/SKILL.md
```

To update, run the install one-liner again.

## Usage

In Claude Code, type:

```
/piratepage
```

Then paste your URL or describe your product.

## Fast Mode

Skip all questions and generate instantly:

```
/piratepage fast piratepage.cc
```

Scrapes the URL, auto-fills positioning, picks Homepage layout, and opens the page in your browser. Zero interaction until you see the result.

## Variations

`/piratepage variations` rewrites a section of your real page in 5 tones: punchy, conversational, benefit-focused, problem-aware and bold-confident. It keeps the same markup and classes and changes only the text. A small toolbar with numbered pills (1-5) sits on each section, so you can switch tones in your dev server. The URL hash records your picks. Tell Claude which numbers you chose and it removes the other variants and the toolbar.

The toolbar script loads from jsDelivr. If your app's Content Security Policy blocks it, the skill inlines `piratepage-picker.js` instead.

## Section Gallery

Browse all 21 section types and their variants visually:

```
/piratepage-gallery
```

Star your favorites, copy the preference JSON, and paste it back to lock in your preferred sections for future pages.

## What's inside

- **SKILL.md** — The complete skill: router, 3 modes, copywriting rules, quality self-validation, 8 page types, 21 section types, 5 variation tones
- **GALLERY.md** — Section gallery skill definition
- **references/** — Tailwind HTML patterns for every section type and variant, the picker example, and `visual-upgrade.md` (styling system)
- **piratepage-picker.js** — Variation picker toolbar (served via jsDelivr, inlined as CSP fallback)
- **build-gallery.sh** — Generates the interactive section gallery
- **install.sh** — One-liner installer

## 8 Page Types

- **Homepage** — Full story: what, why, proof, CTA (6-10 sections)
- **Product Page** — Deep feature showcase (6-8 sections)
- **Service Page** — Trust-first, process-focused (5-7 sections)
- **Pricing Page** — Plans front and center (4-6 sections)
- **Customer Story** — Case study narrative (5-7 sections)
- **Competitor Page** — "Product vs X" comparison that wins the search (6-8 sections)
- **Feature Tour** — Deep-dive on a single feature, outcome-first (6-8 sections)
- **Use Case Page** — "Product for X" vertical landing page (5-7 sections)

## 21 Section Types

navbar, hero, pain, how-it-works, features-grid (5 variants including bento), features-list, testimonials, social-proof, stats, results, pricing, faq, cta, comparison-table, screenshot, showcase, text-block, news, code-sample, founder-story, statement

## Quality Self-Validation

Before showing you anything, the skill runs these checks (the 10th only in Variations mode):

1. **Swap test** — Hero/CTA headlines must be specific to YOUR product
2. **Headline scan** — Headlines tell the complete value story top-to-bottom
3. **Specificity check** — Every section references something specific (name, feature, number)
4. **Banned pattern scan** — No "Everything you need to..." or AI vocabulary
5. **Eyebrow check** — 2-4 words, product facts, not section labels
6. **FAQ headline check** — Leads with the #1 objection, not "FAQ"
7. **Wireframe check** — Product UI sections use sized wireframe placeholders, not grey boxes
8. **CTA check** — [Action Verb] + [What They Get], no "Learn More"
9. **Topic anchoring** — Every headline makes clear what the page is about
10. **Variation distinctness** (Variations mode) — Each tone variant is meaningfully different

Competitor, Feature Tour and Use Case pages add their own page-type checks on top.

## Export Formats

- **HTML** — Single file, opens in browser (loads Tailwind and Google Fonts from CDN)
- **Markdown** — Flat, paste into v0/Cursor/any AI coding tool
- **JSON** — Structured section data for programmatic use

## Competitive Mode

Mention a competitor's URL while building any page type other than Competitor (which has its own "Product vs X" template), and the skill generates a page that specifically counters their positioning. Not by attacking them, but by making your product the obvious choice for someone who already considered the competitor.

## Built from PiratePage

This skill extracts the copywriting intelligence from [PiratePage](https://piratepage.cc), an AI landing page generator with 200+ PRs of prompt engineering. The rules, section types, and quality checks are battle-tested across hundreds of real landing pages.

## License

MIT
