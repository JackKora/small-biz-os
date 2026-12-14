---
description: Specification and layout schema for the financial model spreadsheet, including its tabs, scenario switches, add-on components, summary views, and input rules.
---

# Financial model specification

_Audience: owner. This is a specification to build from, not a file to copy. Build the model as a Claude Sheet named "Business plan financial model" (title it by the router's artifact naming rule) from this spec, and record its link in the `link:` frontmatter field of `modules/business-plan/financial-plan.md`. The spreadsheet holds values only; the reasoning behind inputs lives in `assumptions.md`, and the story lives in `financial-plan.md`._

The layout below is a working schema: follow its tabs, blocks, and column order. Exact row numbers may shift as rows are added; keep references consistent.

## Scenarios: destination and journey

Two independent switches, each with three settings:

- **Destination:** where demand settles, as a share of capacity (low, middle, high plateau). Answers whether the business is worth it once it settles.
- **Journey:** how the business gets there (slow, expected, fast ramp to the plateau), plus opening delay and startup cost overrun. Answers whether the cash lasts to get there.

Only these key drivers get three values. Every other input has one value.

## Add-on components

An add-on is broken into components, the smallest things the owner would sell or skip. Components combine into add-on options (for example, "None", or one or more components together); nothing is listed twice. The owner picks one option on the Summary tab, and that option turns each component on or off.

- **Cost tags:** every startup and operating cost line is tagged either *business* (always counts) or with the one or more add-on components it serves (counts once if any of them is on). An add-on component's variable costs are a percentage of its own revenue; its extra labor is its own cost line.
- **Calculation order**, each step using only the ones before it:
  1. Capacity ceiling: the base ceiling times (1 minus the sum of "core capacity it uses" for the components switched on).
  2. Core volume: the active scenario's fill rate times the ceiling, times (1 plus the sum of "extra core customers it brings" for the components switched on), capped at the ceiling.
  3. Core revenue and core visits (core units times visits per unit) from that volume.
  4. Add-on revenue per component: core visits times share that buy times price.
  5. Costs by tag, as above. Core labor steps are driven by core revenue only. The startup cost overrun applies to all counted startup spending, including the add-ons'.
- Add-on inputs have one value each; they are not scenario drivers. Add-ons follow the scenarios through core visits.
- Component names are keys: use the same name in the options table, the switches, the Revenue table, and the cost tags. Tags match whole names, so one name never matches part of another.
- Adding a core offering or a component touches several places: its Revenue row; a seasonality column (core offering) or an options-table column and a switch row (component); its Projection revenue column; and, for a component, its Offerings comparison row. Then rerun the build checks.

## Tab order

Summary, Global inputs, Revenue, Startup costs, Operating expenses, Loan, Offerings comparison, Lender view, Scenarios, Projection, Chart data. The first tab is the one people look at; everything after Lender view is calculation.

## Layout

**Global inputs**
- Destination drivers: header `Driver | Low | Middle | High | Active | Note`; row: plateau fill rate (share of capacity).
- Journey drivers: header `Driver | Slow | Expected | Fast | Active | Note`; rows: months to plateau, opening delay (months), startup cost overrun.
- Cross-cutting inputs, one per row: planned opening (model month), model month 1 (date of first spending), owner income goal (per year), core variable cost rate (share of core revenue), payroll burden. Payroll burden applies to core labor and owner coverage; enter add-on staff rows and contractor costs at their full cost.
- Add-on options: header `Option | <one column per component>`, one row per option with a checkbox for each component it includes, starting with a "None" row.
- Add-on switches: header `Component | On`, one row per component, calculated (not an input): on if the option selected on the Summary tab includes it.
- Scenario resolution: selected add-on option (reads the Summary add-on picker), selected scenario (reads the Summary scenario picker), selected destination number, selected journey number, and a nine-row lookup table `Scenario | Destination # | Journey #` with labels such as "Middle plateau, expected ramp".
- The Active column reads the driver value for the selected number. Calculations read only the Active column.

**Revenue**
- Core offerings: header `Offering | Price | Per | Units at full capacity per month | Visits per unit | Full-capacity revenue per month | Note`, plus a total row.
- Seasonality: one row per calendar month (1 to 12), one column per core offering (share of full capacity), then `Full-capacity revenue` and `Full-capacity visits` computed per month.
- Add-on components: header `Component | Price | Share of core visits that buy | Extra core customers (%) | Core capacity used (%) | Variable cost (% of its revenue) | Note`.
- Derived factors: capacity factor = 1 minus the sum of core capacity used for components switched on; uplift factor = 1 plus the sum of extra core customers for components switched on.

**Startup costs**
- Uses: header `Item | Estimate | Tag | Counts | Note`. Tag is `business` or a comma-separated list of components; Counts is 1 if the tag is business or any listed component is on, else 0. Rows include a contingency for overruns and a working capital reserve to carry the business through the ramp; both are funds kept in the bank, not spent.
- Totals: counted spending (counted rows excluding the contingency and reserve), overrun (active journey) on counted spending, contingency, reserve, and total uses (all four together).
- Pre-opening spend is counted spending plus overrun. The contingency and reserve stay in cash; the journey's overrun is what models actual overspending.
- Sources: header `Source | Amount | Note`; rows: owner cash contribution, business loan; then total sources and working capital after startup.

**Operating expenses**
- Fixed and tagged costs: header `Expense | Monthly | Starts | Tag | Counts | Note`. Starts is a model month (for example, rent after free months) or "Opening". Add-on extra labor and add-on fixed costs are tagged rows here.
- Core labor (step-fixed): base team per month, added staff per step, core revenue per step, core revenue threshold before the first step. Driven by core revenue only.
- Owner coverage: hours per week that need an added person, hourly rate, and the monthly cost (with payroll burden).

**Loan**
- Rows: principal (reads the loan source), annual interest rate, term in years, first payment (model month), interest-only months, monthly payment after interest-only months.

**Scenarios** (all nine combinations, months in rows)
- Shared columns: month (1 to 36), month of year, full-capacity core revenue and full-capacity core visits for that month (from seasonality), costs that start at a set model month (such as rent), and loan payment.
- Nine column blocks, one per combination, in the lookup table's order. Above each block: its label, destination and journey numbers, and its parameters (plateau fill, opening month, ramp months, pre-opening spend per month). Opening month is the planned opening plus the journey's opening delay. Pre-opening spend is spread evenly over the months before opening. Costs that start at opening are applied inside each block from that block's own opening month, since opening differs by scenario. Each block's columns: `Fullness | Revenue | Net cash flow | Cash`.
- Fullness: 0 before opening, then fill times min(1, months since opening over ramp months), times the uplift factor, capped at 1, times the capacity factor. Revenue: core revenue plus add-on revenue from that fullness. Net cash flow: revenue minus costs that start at a set model month, loan payment, pre-opening spend before opening, and after opening the counted costs that start at opening, core labor, and core and add-on variable costs. Cash: total sources plus the running sum of net cash flow.

**Projection** (the selected scenario in detail, months in rows)
- Columns: month, date, fullness, one revenue column per core offering, one per add-on component, total revenue, core variable costs, add-on variable costs, core labor, rent, other counted fixed costs, startup spending, loan payment, net cash flow, cash balance, and two core-only columns (revenue and net cash flow with all add-ons off).
- Yearly totals below: year 1, 2, and 3 revenue, net cash flow, and year-end cash.

**Offerings comparison**
- Figures are for the scenario selected on the Summary tab.
- Per add-on component: header `Component | On | Year 3 revenue | Variable costs | Own operating costs | Own startup costs | Contribution before shared costs | Core capacity used`.
- Contribution before shared costs is year 3 revenue minus variable costs minus own operating costs. Own startup costs are shown beside it, not subtracted.
- One row for shared add-on costs (costs tagged with more than one component), counted once.
- Totals: year 3 net cash flow with the current switches (from Projection) and with all add-ons off (from the core-only columns).

**Lender view**
- Owner compensation input (the only place owner pay enters the model).
- Per plateau, with the expected ramp: year 3 net cash flow, annual loan payments, cash available for debt service (year 3 net cash flow plus annual loan payments minus owner compensation), and debt service coverage (that cash divided by annual loan payments).

**Chart data** (helper ranges for the Summary charts)
- Cash on hand: `Month | Low plateau, slow ramp | Middle plateau, expected ramp | High plateau, fast ramp | Selected: <scenario>`.
- Fullness: same columns.
- Net cash flow: `Month | Selected: <scenario>`.
- The selected column's header reads the picker, so the legend names the scenario.

**Summary** (dashboard: start at B2, column A narrow, gridlines hidden)
- Title.
- **Survival grid:** destination rows by journey columns, each cell the lowest cash over the 36 months, red below zero, green otherwise. Beneath it, the month of each lowest point.
- **Destination view ("Destination: is it worth it?"):** standalone, not over time. Header `Plateau | Year 3 net cash flow | Owner income goal | Difference | Year 3 per month`, one row per plateau with the expected ramp. Year 3 net cash flow is after loan payments: yellow below the goal, red below zero, green otherwise.
- **Owner coverage cost:** under the destination view, the monthly cost of a person to cover the owner's hours that need an added person (for example, weekends). The step-back decision is made by comparing it with year 3 net cash flow per month, not calculated.
- **Scenario picker:** a dropdown of the nine combinations, directly above the charts and labeled as the drill-down. Default it to a combination that is not one of the three reference lines, so the drill-down is visible from the start.
- **Add-on picker:** a dropdown of the add-on options, next to the scenario picker. Its choices match the options table; adding an option means updating both.
- Everything on the Summary tab, including the survival grid and the destination view, runs with the selected add-on option. To see an add-on's effect, switch the option; the Offerings comparison tab shows the totals with and without add-ons.
- **Three monthly line charts over the 36 months:**
  - Enough money: cash on hand, with three reference lines (low plateau with slow ramp, middle with expected, high with fast) plus the selected scenario as a highlighted line whose legend names it.
  - Making money now: net cash flow, selected scenario only, with the zero line marked.
  - Getting better: how full the business is as a share of capacity, with the same three reference lines plus the selected scenario.

The model excludes owner pay everywhere except the Lender view tab.

## Input rules

- Inputs live in a marked input block at the top of their own tab; only the driver rows, cross-cutting inputs, and the add-on options table go on the Global inputs tab. The two pickers live on the Summary tab, and Global inputs resolves them.
- Input cells are styled differently from calculated cells on every tab.
- Driver rows have three columns (one per setting) plus an Active column chosen by the switch. Calculations read only the Active column.
- No typed numbers inside formulas. Every number in a calculation traces back to an input cell.

## Build checks

After building, read every calculated range and every chart's source range for blanks and errors, and look at each chart as rendered before calling the model done. A model built with blank inputs, as at initialization, gets these checks once its first inputs are in.
