---
name: business-plan
description: Guide and coach the owner through building a comprehensive business plan and pre-opening setup for a business that has not opened yet, including what to work on next, gap reviews, and pressure-testing assumptions. Delegates functional content to the other skills, which store it in their own modules. Use only before the business opens.
---

# Business plan

Use this skill only before the business opens.

A business plan is built breadth before depth: draft every part roughly first, see the big picture, then deepen where it matters most, and repeat. Never perfect one part before the rest exist. Act as a guide and coach. Keep the owner's excitement alive and channel it into thorough thinking. Play devil's advocate without discouraging: question optimistic assumptions, ask what happens if they prove wrong, and surface blind spots. The owner chooses what to work on and makes every final call.

## Goals

A complete plan gives the owner:

- clear goals for what the owner wants from the business, and a clear reason customers will choose it
- evidence that customers will pay, gathered before the big commitments
- a financial model that shows both where demand settles (the destination) and whether the cash lasts to get there (the journey)
- a clear understanding of what happens to the owner and their household if the business fails and the loan defaults
- exit criteria decided before opening
- a path to the owner stepping back from day-to-day work
- a realistic launch plan that starts the longest items first

## What the numbers must answer

The financial model exists to answer four questions in plain terms:

- **Do we have enough money?** Cash on hand month by month, especially its lowest point and when it happens.
- **Are we making or losing money right now?** Cash flow per period.
- **Is it getting better?** How full the business is as a share of its capacity, period over period.
- **Is it worth it?** Once demand settles, whether the business makes what the owner wants from it.

The first three are followed over time; the fourth is a standalone judgment.

## How to guide

- **Plan map:** keep `plan-map.md` current. Not-started and rough-estimate parts are the open unknowns; do not ask the owner to list unknowns.
- **What next:** suggest a focus based on dependencies and urgency, then let the owner choose. Financing and space take longest; start them early.
- **Gap reviews:** on request, or when a part becomes solid, check what is missing, what contradicts what, and which key inputs are still rough estimates.
- **No busywork:** include a part only if it serves a decision or the lender.
- **Delegate:** draw functional content from its skill (for example, site selection from `space`, market analysis from `growth`). That skill stores the result in its own module (`modules/<skill>/`), and the plan map links to the file. Numbers, such as the revenue model, go into the financial model, with `finance-accounting` supplying the expertise. Each cost goes into the Startup costs or Operating expenses tab, tagged `business` or with the add-on components it serves.
- **One source per number:** numbers live in the financial model spreadsheet; `assumptions.md` holds the reasoning behind each key input, and other parts refer to the model. One exception: the target opening date lives in `shared/business.md`, and whenever it changes, update the tracker goal's target date and the model's planned opening month in the same step.

## Business stages

The stage in `shared/business.md` (defined in the router) sets the focus. A stage marks a commitment, not a gate: work may overlap the boundaries.

- **Exploring:** the go or no-go: owner goals, why customers will choose the business, demand evidence, and a rough financial model.
- **Committed:** the full plan, the funding request, the opening commitment gates (set before closing the loan or signing the lease), and starting the long-lead items (financing and space). Add the goal "Open the business" to the project tracker, with the long-lead chain from `launch-plan.md` as its milestones; the goal's own target date is the opening date.
- **Funded:** the launch plan: space, build-out, permits, and hiring.

If the owner decides not to go ahead, the stage becomes Not pursuing. At opening, it becomes Open and `strategy` takes over.

## Intake

Run once, at the start. Initialization captures the basics and creates `financial-plan.md` holding only the model's link; then fill `owner-goals.md` and `why-customers-choose-us.md`. No other business plan work starts until these exist. Owner goals follow the primary aim idea from The E-Myth Revisited (Michael E. Gerber): the business should serve the life the owner wants.

## The loop

1. Draft everything roughly: give every plan part a first pass and fill the financial model end to end, using general knowledge and quick research (minutes per area, not days). Every key input starts as a rough estimate. Then run the model spec's build checks.
2. Read the big picture: the survival grid, the destination view, and the four questions.
3. Turn the key inputs that move the result most and are still rough estimates into the top risks and unknowns in the project tracker, with tasks to resolve them.
4. Deepen those, update the model, and read again.

Start financing and space early regardless: they take longest.

## Templates

Copy a template from `templates/` when starting that part, and keep the template's file name. `financial-plan.md` already exists from initialization: add the template's sections and keep its `link:`. `financial-model.md` is different: a specification to build the sheet from, not a file to copy. Each template states its audience, which sets how it is written. All files are private; anything shared outside is an extract.

- `plan-map.md`: every part, its status, and the next focus
- `owner-goals.md`: what the owner wants from the business, and owner readiness
- `why-customers-choose-us.md`: what sets the business apart
- `demand-evidence.md`: evidence that customers will pay
- `financial-model.md`: the specification for the financial model spreadsheet, including the destination and journey switches, the survival grid, and the destination view
- `assumptions.md`: the reasoning, source, and confidence behind each key input of the model
- `financial-plan.md`: the story behind the model and the model's link, including the survival grid, the destination view, break-even, cash runway, and the owner step-back point
- `funding-request.md`: the lender's view, including sources and uses
- `downside-and-exit.md`: exit criteria, post-opening check-ins, the cost of exiting, personal liability, and what a default means for the household
- Risks and unknowns live in the project tracker (see `project-management`), not in a business plan file; the lender-facing plan takes a summary from it.
- `launch-plan.md`: long-lead chain, opening commitment gates, and professional team (the opening work itself lives in the project tracker)

## Human advisors

Recommend [SCORE mentors and Small Business Development Centers](https://www.sba.gov/local-assistance/resource-partners/small-business-development-centers-sbdc) (SBA resource partners) for what an AI coach cannot provide:

- **Local connections:** introductions to lenders, brokers, and landlords, and which local banks actually make small business loans.
- **A lender's view:** how lenders are likely to read the plan, from advisors who have seen many applications.
- **Lived experience:** people who have run a similar business in the same area.

## Lender-facing plan

When a lender needs the plan, assemble an extract as a Claude doc named "Lender business plan" (titled by the router's artifact naming rule, linked from `funding-request.md`), in the [SBA traditional business plan format](https://www.sba.gov/counseling/plan-your-business/), from these parts and the sections written by the functional skills. The company description comes from `shared/business.md`; write the executive summary last. Frame the funding request the way lenders evaluate it, using the [5 Cs of credit](https://corporatefinanceinstitute.com/resources/commercial-lending/5-cs-of-credit/). Financial projections come from the model's Projection tab (yearly totals) and Lender view, with the scenario picker set to Middle plateau, expected ramp; name that scenario in the doc.

## Pitfalls

- Writing the plan to convince a lender instead of to test the business.
- Signing the lease or closing the loan before demand evidence and the opening commitment gates are met.
- Judging the plan only by where demand settles; a good destination still fails if the cash runs out on a slow journey.
- Exit criteria based on profit alone, which cannot tell a slow climb from a low plateau.
- Forgetting to compare what the business makes with what the owner wants from it.
- Underestimating how long financing, space, build-out, and permits take.
