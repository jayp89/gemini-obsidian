# claude-obsidian — Gemini + Obsidian Wiki Vault

This folder is a Gemini CLI extension and an Obsidian vault.

**Extension name:** `claude-obsidian`
**Skills:** `wiki`, `wiki-ingest`, `wiki-query`, `wiki-lint`
**Vault path:** This directory (open in Obsidian directly)

## What This Vault Is For

This vault demonstrates the LLM Wiki pattern — a persistent, compounding knowledge base for Gemini + Obsidian. Drop any source, ask any question, and the wiki grows richer with every session.

## Vault Structure

```
.raw/           source documents — immutable, Gemini reads but never modifies
wiki/           Gemini-generated knowledge base
_templates/     Obsidian Templater templates
_attachments/   images and PDFs referenced by wiki pages
```

## How to Use

Drop a source file into `.raw/`, then tell Gemini: "ingest [filename]".

Ask any question. Gemini reads the index first, then drills into relevant pages.

Run `/wiki` to scaffold a new vault or check setup status.

Run "lint the wiki" every 10-15 ingests to catch orphans and gaps.

## Cross-Project Access

To reference this wiki from another Gemini CLI project, add to that project's GEMINI.md:

```markdown
## Wiki Knowledge Base
Path: /path/to/this/vault

When you need context not already in this project:
1. Read wiki/hot.md first (recent context, ~500 words)
2. If not enough, read wiki/index.md
3. If you need domain specifics, read wiki/<domain>/_index.md
4. Only then read individual wiki pages

Do NOT read the wiki for general coding questions or things already in this project.
```

## Plugin Skills

| Skill | Trigger |
|-------|---------|
| `wiki` | Setup, scaffold, route to sub-skills |
| `wiki-ingest` | Single or batch source ingestion |
| `wiki-query` | Answer from wiki content |
| `wiki-lint` | Health check |
| `save` | File the current conversation as a structured wiki note |
| `autoresearch` | Autonomous research loop: search, fetch, synthesize, file |
| `canvas` | Visual layer: add images, PDFs, notes to Obsidian canvas |

## Custom Commands

| Command | Description |
|---------|-------------|
| `/wiki` | Bootstrap or check the wiki vault |
| `/save` | Save conversation/insight to wiki |
| `/autoresearch` | Run autonomous research loop |
| `/canvas` | Manage visual Obsidian canvas |

## Automatic Context

This extension automatically loads `wiki/hot.md` at session start and auto-commits wiki changes to git after tool use.
