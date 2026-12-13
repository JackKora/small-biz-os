---
name: project-management
description: Turn goals into milestones and tasks, keep one project tracker of goals, milestones, tasks, and risks and unknowns, and run weekly, monthly, quarterly, and annual planning. Use for planning and prioritizing work, tracking what needs to be done, and reviewing risks and unknowns, in any stage of the business.
---

# Project management

Keep everything the business is working toward and on in one place: the project tracker, a Claude Sheet built from `templates/project-tracker.md`. Its link lives in the `link:` frontmatter field of `modules/project-management/project-tracker.md`, a file that holds only a description and that link. Goals come from `business-plan` before opening and from `strategy` once open; this skill turns them into work and keeps it moving. Other skills add tasks and risks and unknowns to the tracker, tagged with their module. Refer to items by ID; never copy them into Markdown files.

## Capture

When a task or a risk or unknown comes up in any conversation, offer to add it at a natural break, tagged with its module; add it right away only when the owner asks. One trusted place, as in [Getting Things Done](https://en.wikipedia.org/wiki/Getting_Things_Done) (David Allen).
Pitfalls: to-dos kept in heads, chats, and scattered notes; adding a duplicate instead of updating the existing item.

## Goal breakdown

Turn a goal into dated milestones and tasks, with dependencies between milestones. For a dated goal, find the [critical path](https://en.wikipedia.org/wiki/Critical_path_method): the chain of milestones that decides the date. When a milestone on the critical path slips, re-plan right away and show what moves with it.
Pitfalls: goals with no milestones; milestones with no dates; ignoring dependencies, so one late item silently moves the goal.

## Weekly planning

Review what got done and what slipped, check what is due, re-rank tasks by moving rows (the top row matters most), and scan new and high-impact risks and unknowns. Rank with the [Eisenhower matrix](https://en.wikipedia.org/wiki/Time_management#The_Eisenhower_Method): urgent versus important.
Pitfalls: ranking by urgency alone, so important work never starts; planning more than the week can hold.

## Monthly planning

Check each milestone (on track, at risk, late), re-plan dates honestly, and review every open risk and unknown and its path to green.
Pitfalls: moving dates without asking why they slipped; risks and unknowns that sit open for months with no progress.

## Quarterly planning

Check progress on each goal and set the next quarter's milestones. Hold a short retrospective: what worked, what did not, and what to change in how the work gets done. Once the business is open, `strategy` chooses the goals and this skill plans the work.
Pitfalls: too many goals at once; goals that never change even when the business does.

## Annual planning

Turn the year's goals (from `strategy` or `business-plan`) into big milestones, and archive goals the owner retires.
Pitfalls: an annual plan that is never revisited during the year.

## Housekeeping

Move finished goals, milestones, and tasks, and resolved risks and unknowns, to their Done tabs, keeping their IDs. A recurring task stays on the Tasks tab: when it is done, move its due date to the next occurrence.
Pitfalls: active tabs cluttered with finished work; copying items between tabs or files instead of referring to their IDs.
