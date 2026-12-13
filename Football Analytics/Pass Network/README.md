# Football Passing Network Analysis

## Project Overview

This project explores passing networks in professional football
through a data-driven analysis of the UEFA Champions League
match between Napoli and Manchester City.

The analysis aims to investigate passing connections, player
involvement and team passing structures through network
visualization.

## Objectives

- Identify the main passing connections between players.
- Assess individual involvement in passing sequences.
- Explore the team's passing structure.
- Identify the most influential players within the passing network.
- Support tactical interpretation through data visualization.

## Data Source

- **Source:** UEFA – Official Passing Distribution
- **Competition:** UEFA Champions League
- **Match:** Napoli vs Manchester City
- **Date:** 24 November 2026
- **Final score:** 2–2

## Methodology

The analysis was conducted using R and involved the following steps:

1. Data collection and preprocessing.
2. Construction of the player-to-player passing matrix.
3. Calculation of individual passing involvement.
4. Construction of a directed and weighted passing network.
5. Network visualization using the team's nominal formation.
6. Interpretation of passing patterns and player connections.

### Network Structure

| Component | Description |
|---|---|
| Nodes | Players included in the starting XI |
| Node size | Total passes sent and received within the network |
| Edges | Passing connections between players |
| Edge direction | Direction of the passes |
| Edge weight | Number of passes between players |
| Node position | Nominal position within the team's formation |

## Tools & Technologies

- R
- RStudio
- Data preprocessing
- Exploratory Data Analysis (EDA)
- Network Analysis
- Data Visualization

## Limitations

The analysis focuses on the starting XI and uses aggregated
full-match passing data.

Player positions represent the nominal formation rather than
actual average positions derived from tracking data.

Consequently, the network provides a descriptive representation
of passing relationships rather than a complete reconstruction
of the team's tactical behaviour.

## Author

**Alberto Marchi**

Football Data Analyst & Certified Football Match Analyst
