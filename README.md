# Small Business OS

A file-based operating system for running a small business with Claude Code. It is a set of skills (business plan, project management, finance and accounting, legal, people, space, operations, growth, offerings, strategy, and risk and compliance) that act as a mentor to the owner, plus a private data repository that holds the business's own information.

This repository holds only the reusable logic: skills and templates. Business data never goes here.

## Install

```bash
./install.sh
```

The installer asks for the data directory (press Enter for `~/small-biz-os-data`). To skip the prompt, pass it directly:

```bash
./install.sh --data-dir /absolute/path/to/small-biz-os-data
```

It creates the private data repository, links its `CLAUDE.md` to this repository's router and its `.claude/skills` to this repository's `skills/` folder, and runs `git init`. Because these are links, updates to this repository, including new skills, take effect right away; you need to run the installer only once (rerun it if you move this repository). Personal skills unrelated to Small Business OS go in `~/.claude/skills/` as usual.

Then open Claude Code from the data directory. On first use, Claude initializes the business.

## Where things live

- **This repository:** skills (`skills/`) and the router that the data repository's `CLAUDE.md` links to (`templates/data/CLAUDE.md`).
- **Data repository:** `shared/` for the business basics and local rules, `modules/<skill>/` for each skill's Markdown files, and `notes/` for free-form ideas and research.
- **Claude Sheets:** numbers and tracked items, such as the business plan financial model and the project tracker. Each is titled "Small Biz OS – <name>" and linked from the Markdown file that owns it.
