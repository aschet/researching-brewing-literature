# Researching Brewing Literature

A skill for finding, ranking and obtaining beer-brewing literature.

- **Ranks sources** by fit, tier and directness: analytical standards (MEBAK, EBC, ASBC) first,
  then journals and technical books, then home-brewing sources.
- **Cites methods at their original:** formulas and constants are traced from calculators and
  books back to the publication where they originate.
- **Searches locally first,** including the full text of your PDFs and e-books, then online
  (Crossref, OpenAlex, open-access repositories, archived copies).
- **Writes reading lists** and, for article work, a checked `.bib` file and an `evidence.md`
  that records what each source supports and what could not be obtained.
- **Files PDFs** into your library with a fixed naming scheme and topic folders.

## Requirements

- `python3` and `pdftotext` (Poppler) for searching PDFs.
- A browser tool, where a site needs one to deliver a PDF.
- A folder for your library; the skill asks for it on first use, together with any further folders
  that hold sources (magazine archives, books).

## Installation

### Claude Code, as a Plugin

```bash
claude plugin marketplace add aschet/researching-brewing-literature
claude plugin install researching-brewing-literature@brewing-literature
```

From a local clone, use its path instead of `aschet/researching-brewing-literature`.

### Claude Code, as a Plain Skill

```bash
git clone https://github.com/aschet/researching-brewing-literature.git researching-brewing-literature
ln -s "$PWD/researching-brewing-literature/skills/researching-brewing-literature" ~/.claude/skills/
```

Use a project's `.claude/skills/` instead of `~/.claude/skills/` to limit it to that project.

### Claude Desktop and claude.ai

Build the zip and upload it under Settings, Capabilities, Skills (code execution must be
enabled):

```bash
./scripts/package.sh
```

### Claude Agent SDK

Place the skill folder in `.claude/skills/` of the SDK's working directory, set `settingSources`
to include `"project"` and add `"Skill"` to `allowedTools`.

### OpenAI Codex and ChatGPT

The skill follows the open Agent Skills format (a folder with `SKILL.md`, `name` and
`description` in the front matter), which OpenAI's products read as well.

- **Codex CLI and IDE extension:** copy `skills/researching-brewing-literature/` to
  `~/.codex/skills/` (or `~/.agents/skills/`) and restart Codex. Codex lists the skill in its
  skills table and loads `SKILL.md` and the `references/` files on demand; this was checked with
  Codex CLI 0.180.0 against a local model through Ollama. OpenAI's documentation names
  `.codex/skills/` and `.agents/skills/` for project skills; check the current Codex
  documentation for the one in use.
- **ChatGPT** (Business, Enterprise, Healthcare and Edu workspaces): Skills, Create, Upload from
  your computer, with the zip from `./scripts/package.sh`. Availability depends on workspace
  settings.
- **OpenAI API:** upload the zip through the Skills API.

The instructions mention "a browser tool"; any browsing tool the platform offers serves.

### Other Tools That Read Agent Skills

Copy `skills/researching-brewing-literature/` into the tool's skills folder; see the tool's
documentation for the location.

## Usage

Ask for literature on a brewing topic, a reading list, the full text of a paper or DOI, or a
check of a reference. Example: "Which literature do you recommend on EBC wort colour? My library
is in `~/Brauen`."

## License

MIT, see `LICENSE`.

## Layout

- `skills/researching-brewing-literature/SKILL.md` workflow and ranking.
- `skills/researching-brewing-literature/references/` source list, fetching routes, BibTeX rules
  and the library scheme.
- `scripts/package.sh` builds the upload zip.
