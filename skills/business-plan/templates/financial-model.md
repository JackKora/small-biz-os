---
description: Specification for the financial model spreadsheet, including its tabs, scenario switches, summary views, and input rules.
---

# Financial model specification

_Audience: owner. This is a specification to build from, not a file to copy. Build the model as a Claude Sheet named "Business plan financial model" (title it by the router's artifact naming rule) from this spec, and record its link in the `link:` frontmatter field of `modules/business-plan/financial-plan.md`. The spreadsheet holds values only; the reasoning behind inputs lives in `assumptions.md`, and the story lives in `financial-plan.md`._

## Scenarios: destination and journey

Two independent switches, each with three settings:

- **Destination:** where demand settles, as a share of capacity (low, middle, high plateau), plus price if it is uncertain. Answers whether the business is worth it once it settles.
- **Journey:** how the business gets there (slow, expected, fast ramp to the plateau), plus opening delay and startup cost overrun. Answers whether the cash lasts to get there.

Only these key drivers get three values. Every other input has one value.

## Tabs

- **Global inputs:** the two switches and the cross-cutting inputs (start date, planned opening month, owner income goal, tax rates, inflation).
- **Startup costs:** every pre-opening cost, a contingency for overruns, and a working capital reserve to carry the business through the ramp, plus sources and uses of funds, including the owner's cash contribution.
- **Revenue:** one input block per offering (price, capacity per session or event, plateau fill rate, months to plateau, monthly seasonality factors), the capacity ceiling those imply, and monthly revenue.
- **Operating expenses:** fixed costs (rent at total occupancy cost, insurance, software), variable costs that follow demand, and labor as step-fixed costs added as demand crosses thresholds, by worker type. Also the owner coverage inputs: hours per week that need an added person, and the hourly rate, with payroll burden applied.
- **Loan:** terms and the monthly payment schedule.
- **Monthly projection:** profit and loss and cash flow for 36 months, monthly throughout, with yearly totals. Month 1 is the first spending (such as signing the lease), not opening day.
- **Summary:** a high-level view that answers the skill's four questions without wading through the numbers.
  - **Survival grid:** a three-by-three grid of every destination and journey combination, each cell showing the lowest cash point over the 36 months (amount and month), red if it goes below zero. The one place all nine combinations sit side by side.
  - **Three monthly line charts over the 36 months:**
    - Enough money: cash on hand, with three reference lines (low plateau with slow ramp, middle with expected, high with fast) plus the selected scenario.
    - Making money now: net cash flow, selected scenario only, with the zero line marked. Seasonal swings make overlapping lines unreadable.
    - Getting better: how full the business is as a share of capacity, with the same three reference lines plus the selected scenario.
  - **Scenario picker:** a dropdown of the nine combinations, placed directly above the charts and labeled as the drill-down. The chosen combination is added to each chart as a highlighted line whose legend names it (for example, "Selected: High plateau, slow ramp"). Default it to a combination that is not one of the three reference lines, so the drill-down is visible from the start.
  - **Destination view ("Destination: is it worth it?"):** standalone, not over time. For each plateau, year 3 net cash flow after loan payments, also shown per month, against the owner's income goal.
  - **Owner coverage cost:** under the destination view, the monthly cost of a person to cover the owner's hours that need an added person (for example, weekends). The step-back decision is made by comparing it with year 3 net cash flow per month, not calculated.
- **Lender view:** the owner compensation input (the only place owner pay enters the model) and debt service coverage after owner compensation for each scenario.

The model excludes owner pay everywhere except the Lender view tab.

## Input rules

- Inputs live in a marked input block at the top of their own tab; only cross-cutting inputs go on the Global inputs tab.
- Input cells are styled differently from calculated cells on every tab.
- Driver rows have three columns (one per setting) plus an Active column chosen by the switch. Calculations read only the Active column.
- No typed numbers inside formulas. Every number in a calculation traces back to an input cell.

## Build checks

After building, read every calculated range and every chart's source range for blanks and errors, and look at each chart as rendered before calling the model done. A model built with blank inputs, as at initialization, gets these checks once its first inputs are in.
