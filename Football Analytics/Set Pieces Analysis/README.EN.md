🇮🇹 [Leggi in Italiano](READMEit.md)

# Set-Piece Analysis in Serie A and European Leagues

## Project Overview

This project analyzes the contribution of set pieces to football teams' attacking output, using statistical data from the 2025/26 season collected from WhoScored.

The analysis focuses on Serie A, evaluating the share of dead-ball situations out of total goals scored and assists provided, before expanding into a cross-league comparison across Europe's top five leagues.

## Objectives

- Quantify the contribution of set pieces to attacking output.
- Identify the teams with the highest share of set-piece goals and assists.
- Compare the distribution of set-piece goal shares across Europe's top five leagues.

## Data Source

**Source:** [WhoScored](https://www.whoscored.com/)

**Unit of observation:** team.

**Leagues analyzed:**
- Serie A
- Premier League
- LaLiga
- Bundesliga
- Ligue 1

## Methodology

Data processing and analysis were carried out in **R** through the following steps:

1. Data import, cleaning, and integration.
2. Construction of statistical indicators.
3. Descriptive analysis and cross-team / cross-league comparisons.
4. Data visualization using `ggplot2` and `ggimage`.

### Indicators Used

| Indicator | Definition |
|---|---|
| Set-piece goal share | Set-piece goals / Total goals |
| Set-piece assist share | Set-piece assists / Total assists |
| Open-play goal share | (Open-play goals + Counter-attack goals) / Total goals |

Set-piece assists include those resulting from corner kicks, free kicks, and throw-ins.

## Tools and Technologies

**Programming Language:** R

**IDE:** RStudio

### Packages Used

- `readxl` – Data import.
- `dplyr` – Data manipulation and integration.
- `tidyr` – Data tidying and organization.
- `ggplot2` – Data visualization.
- `ggimage` – Integrating team logos into plots.
- `scales` – Formatting scales and percentages.
- `writexl` – Data export.

## Visualizations

### 1. Set-Piece Goal Share – Serie A

Comparison across Serie A teams based on the share of goals scored from set pieces relative to total goals scored.

![Set-Piece Goal Share](figures/quota_gol_piazzati.png)

### 2. Set-Piece Assist Share – Serie A

Analysis of the share of assists generated from corner kicks, free kicks, and throw-ins out of total assists provided.

![Set-Piece Assist Share](figures/quota_assist_piazzati.png)

### 3. Comparison Across Europe's Top Five Leagues

Boxplot comparison of the set-piece goal share distribution across Europe's top five football leagues.

![Leagues Comparison](figures/boxplot%20campionati.png)
