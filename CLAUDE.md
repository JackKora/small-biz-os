# Small Business OS development instructions

This repository contains reusable, generic logic for running a small business with Claude Code. It must never contain business data.

## Invariants

- Keep all business data (people, customers, vendors, contracts, finances, addresses, accounts, credentials) out of this repository. That data belongs in the private data repository created by `install.sh`.
- Keep routing, persistence, and frontmatter policy in `templates/data/CLAUDE.md`. Keep domain methodology in each skill under `skills/<name>/SKILL.md`.
- Keep skills concise. Give general direction, the key risks to raise, and frameworks named in one line, and trust the model with the rest.
- In each skill subsection, name the area's common pitfalls and their consequences, not just its topics. Keep each subsection to about five lines. Do not state unverified figures as fact.

## Changes

- Installation and upgrades must never overwrite files in the data repository.
- Each skill is a directory under `skills/` containing a `SKILL.md` whose frontmatter has `name` (matching the directory name) and `description`.
- Review every change for generic-only content before publishing.
