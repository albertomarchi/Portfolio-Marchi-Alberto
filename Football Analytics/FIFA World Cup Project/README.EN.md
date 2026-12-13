🇮🇹 [Leggi in Italiano](README.md)

# Shots from Outside the Box: Tactical Choice or Fallback Solution?
### An Empirical Analysis of the 2026 FIFA World Cup

**Football Data Analytics | FIFA World Cup 2026**

Quantitative analysis of the attacking choices of the 48 national teams participating in the 2026 FIFA World Cup, focusing on the propensity to shoot from outside the box and its relationship with the ability to create goal-scoring chances.

The objective is to test whether relying on long-range shots represents an intentional attacking strategy or is associated with difficulties in penetrating the opponent's penalty area.

## Dataset

- **Sources:** FIFA, SofaScore, Diretta.it
- **Sample:** 48 national teams
- **Competition:** FIFA World Cup 2026
- **Unit of observation:** National team
- **Matches observed:** 3 to 8 per team

The main variables used include:

- Total shots and shots from outside the box
- Ball possession
- Touches in the opponent's penalty area
- Big chances created
- Expected Goals (xG)
- Shot accuracy
- Goals scored

## Methodology

The analysis combines descriptive statistics, normalized KPI construction, and correlation analysis.

The primary indicator is **outside-the-box shot propensity**, calculated as:

**Propensity = Shots from outside the box / Total shots**

Spearman rank correlations are used to evaluate relationships between variables, supported by scatterplots, correlation matrices, and comparative visualizations.

## Key Findings

- **Attacking penetration:** Outside-the-box shot propensity is strongly and negatively associated with touches in the opponent's penalty area per shot (ρ = -0.673; p < 0.001).
- **Chance creation:** Teams that generate fewer big chances per shot tend to shoot more frequently from distance (ρ = -0.560; p < 0.001).
- **Shot quality:** Higher outside-the-box shot propensity is associated with lower xG per shot (ρ = -0.576; p < 0.001).
- **Finishing efficiency:** No statistically significant relationship emerges between outside-the-box shot propensity and finishing efficiency measured by the Goals/xG ratio (ρ = 0.100; p = 0.499).

The findings suggest that shooting from distance may also reflect difficulties in building chances inside the penalty area, without necessarily translating into higher finishing efficiency.

## Applied Skills

`Football Data Analysis` · `Data Cleaning` · `Descriptive Statistics` · `Attacking KPIs` · `Spearman Correlation` · `Data Visualization`

## Limitations

The analysis covers a single tournament, with a limited number of matches per national team. The identified correlations describe statistical associations and do not establish causal relationships.

## Project Materials

- [Full Article (PDF)](Articolo%281%29.pdf) — Analysis, charts, and interpretation of results.
- [Dataset (Excel)](team_stats_final_pulito%281%29.xlsx) — Data used for the study.

## Authors

**Alberto Marchi · Alessio Salustri**

Football Data Analysts
