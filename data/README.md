# Payroll data dictionary

`payroll.csv` contains one row per MLB team (30 rows) from the October 19, 2026 competitive-balance-tax payroll snapshot. Payroll figures are in USD millions and rounded to one decimal place.

| Variable | Definition | Type | Unit / format | Source |
| --- | --- | --- | --- | --- |
| `team` | Team nickname | Character | Text | RotoWire snapshot |
| `abbr` | Team abbreviation used in charts | Character | Text | Project labels |
| `payroll` | 2026 competitive-balance-tax payroll snapshot | Numeric | USD millions, rounded to 0.1 | Spotrac via BetMGM, reported by RotoWire |
| `color` | Color used to label the team in the chart | Character | Hex RGB | Project visualization |

Source: [RotoWire](https://www.rotowire.com/baseball/article/mlb-salary-cap-impact-what-every-team-would-shed-or-add-150722), using Spotrac via BetMGM. The proposal and target year are described by [MLB.com](https://www.mlb.com/news/mlb-increases-cap-and-floor-in-latest-proposal-sets-2028-target).

Missing values: no NA values in any of the four columns in this 30-row file. The logo script also retains a frozen inline copy of the team snapshot and embedded marks for the original graphic.

Limitations: this is a rounded historical snapshot, not a forecast of 2028 payrolls or cash spending. Using displayed team figures produces totals that differ by $0.1 million from published full-floor additions and reductions. The scenarios hold payrolls fixed and measure distances to proposed boundaries; they do not model team decisions or competitive outcomes. Source and team-mark redistribution rights require review.
