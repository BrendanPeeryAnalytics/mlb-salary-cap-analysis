# Which MLB teams would face the biggest payroll changes?

## Run and verify the public analysis

Install R 4.5.3 and [Quarto](https://quarto.org). Download and unpack the repository, open a terminal in its root and run:

```sh
Rscript --vanilla run_all.R
```

The first run needs internet access for missing R packages. Source builds may require compilers and system libraries (see the [Linux setup](.github/workflows/reproduce.yml)). The script checks versions against [renv.lock](renv.lock), restores missing or mismatched packages to a separate user cache, and checks the published estimates. It writes HTML reports, charts and session information into a fresh `run-*` directory. Keep that folder together to view the reports and exclude it from commits.

[GitHub Actions](https://github.com/BrendanPeeryAnalytics/mlb-salary-cap-analysis/actions/workflows/reproduce.yml) runs the same command on pushes and pull requests. This check covers the public inputs below. Optional private inputs and live data collection are outside the check.

## Reproduce the full workflow

[Original logo infographic script](logo-chart.R) · [Editable scenario model](analysis.R) · [Abbreviation chart](chart.R)

Install ggplot2, png, ragg, jsonlite and systemfonts. Run these commands in the repository directory:

    Rscript logo-chart.R
    Rscript analysis.R
    Rscript chart.R
    quarto render report.qmd --to html

The archived ggplot2 and grid script contains the original embedded team marks, colors, label positions and payroll snapshot. It produces rebuilt-infographic.png without downloading assets. The headline font falls back to sans if Impact is unavailable. The published image was reproduced byte for byte on the original Mac. For alternative assumptions use scenario() in analysis.R. The logo chart is a frozen snapshot and includes fixed annotations. Team marks belong to their owners and are credited below.

## Project overview

**Brendan Peery** · Sports analytics · R, ggplot2 and Quarto

**Twenty of 30 teams fell outside the proposed range** when I applied the November 2026 proposal to a snapshot of 2026 competitive balance tax payrolls. The Dodgers had the largest dollar gap at $174.9 million above the cap. The Marlins faced the largest proportional change. Closing their $95.8 million gap would more than double their $84.4 million payroll.

[![Eight teams above the cap, ten in range and twelve below the full floor. Each marker shows one team's payroll.](infographic.png)](infographic.png)

## Why the floor matters

The proposal targeted 2028. It allowed a club to spend as little as 90% of the floor in one year if it met the full requirement over three years. Holding every payroll fixed, that distinction changes the direction of the league-wide net adjustment.

| Scenario | Below floor | In range | Above cap | Total additions | Total reductions | Net change |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Full floor of $180.2M | 12 | 10 | 8 | $661.70M | $511.90M | +$149.80M |
| One-year minimum of $162.18M | 12 | 10 | 8 | $445.46M | $511.90M | −$66.44M |

All 12 teams below the full floor were also below the one-year minimum. Lowering the comparison by $18.02 million per team therefore reduces the combined gap by **$216.24 million**. A single season cannot establish three-year compliance.

## Method and limits

For each team, move payroll to the nearest boundary only if it falls outside the range. A $258.2 million cap applies in both scenarios. Teams inside the range stay put. This exercise measures distances from a historical proposal. It cannot predict 2028 contracts, future accounting rules, team decisions or competitive balance.

The [input table](payroll.csv) contains team names, abbreviations, payroll in millions of dollars and label colors. It uses published tax payrolls rounded to $0.1 million. Summing these inputs yields $0.1 million less in additions and $0.1 million more in reductions than RotoWire's full-floor totals. The calculations retain the displayed team figures throughout.

## Run the analysis

From the repository root, run the following in R. The calculations use base R.

```r
source("analysis.R")
comparison
full[c("team", "payroll", "target", "change", "status")]
# Try another hypothetical range in millions
summarize_gaps(scenario(floor_m = 175, cap_m = 265))
```

[analysis.R](analysis.R) checks the team count, boundary cases and totals. Run [chart.R](chart.R) with ggplot2 and ragg installed to reproduce the [abbreviation version](comparison.png) without third-party logo files. Render [report.qmd](report.qmd) with Quarto and knitr for a team-by-team table.

## Sources and credits

- [MLB.com](https://www.mlb.com/news/mlb-increases-cap-and-floor-in-latest-proposal-sets-2028-target) documents the proposal and target year.
- [RotoWire](https://www.rotowire.com/baseball/article/mlb-salary-cap-impact-what-every-team-would-shed-or-add-150722) reports the thresholds and the October 19, 2026 Spotrac payroll snapshot via BetMGM.
- The presentation graphic uses ESPN team marks via [team-logos](https://github.com/frertommy/team-logos). Marks belong to their respective owners.

Adapted from Brendan Peery's technical communication project with AI assistance on R code, verification, scenario comparisons and documentation.
