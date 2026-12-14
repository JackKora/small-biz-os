---
description: Specification for the project tracker spreadsheet, including its tabs, columns, IDs, and rules.
---

# Project tracker specification

_Audience: owner. This is a specification to build from, not a file to copy. Build the tracker as a Claude Sheet named "Project tracker" (title it by the router's artifact naming rule) from this spec, and record its link in the `link:` frontmatter field of `modules/project-management/project-tracker.md`._

## Rules

- IDs use a prefix (G- goals, M- milestones, T- tasks, R- risks and unknowns) and are never reused.
- Links go one way, from child to parent: a milestone points to its goal, and a task points to its milestone and to the risk or unknown it helps resolve.
- Every ID in a link column (Goal, Depends on, Milestone, Risk or unknown) is a clickable link to that item's row. Build it with a formula that finds the row by ID, so the link keeps working when rows move, and that falls back to the matching Done tab when the item has moved there: `=LET(r,MATCH("G-01",Goals!$A:$A,0),d,MATCH("G-01",'Done – Goals'!$A:$A,0),IF(ISNUMBER(r),HYPERLINK("<sheet link>#<Goals link fragment>~A"&r&"-E"&r,"G-01"),IF(ISNUMBER(d),HYPERLINK("<sheet link>#<Done – Goals link fragment>~A"&d&"-G"&d,"G-01"),"G-01")))`. Each end column is that tab's last column (a Done tab has two more columns than its active tab), and tab names with spaces or dashes are quoted. If the owner types a plain ID, turn it into a link. A cell that holds several IDs stays plain text.
- Task rank is row order: the top row matters most. Re-rank by moving rows.
- A recurring task is one row that stays. Its due date is always the next occurrence.
- Finished items move to their Done tab, keeping their ID. Nothing is copied.

## Tabs

Active tabs come first; Done tabs sit to their right.

**Goals:** ID, Goal, Target date, Success measure (how we know it is achieved), Status (on track, at risk, off track).

**Milestones:** ID, Milestone, Goal (ID), Target date, Depends on (milestone IDs that must finish first), Status (on track, at risk, late).

**Tasks:** ID, Task, Module, Milestone (ID; blank for operational tasks), Risk or unknown (ID; blank if none), Due date (optional), Status (to do, in progress, blocked), Owner, Repeats (blank, or a schedule in plain words such as "first Monday of each month"), Notes (why it is blocked, or short context).

**Risks and unknowns:** ID, Risk or unknown, Type (risk or unknown), Module, Impact (what happens if it is not resolved, in plain words), Impact level (high, medium, low), Likelihood (high, medium, low), Path to green (the steps that resolve or contain it, including the response: avoid, reduce, transfer, or accept), Status (open, watching).

**Done – Goals**, **Done – Milestones**, **Done – Tasks**: the same columns as the active tab, plus Done date and Outcome (one line on what happened).

**Done – Risks and unknowns:** the same columns as the active tab, plus Resolved date and Outcome.
