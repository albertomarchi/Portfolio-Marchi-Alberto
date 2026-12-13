🇮🇹 [Leggi questo README in Italiano](README.it.md)

# Determinants of Renewable Energy Consumption in the European Union

**Master's Thesis in Economics, Finance and Public Policy**  
University of Cagliari | 2026

**Tech Stack:** `R` · `Panel Data` · `Econometrics` · `Data Visualization` · `Statistical Analysis`

---

## Project Overview

This project analyzes the economic, energy, technological, and climatic determinants of renewable energy consumption across the 27 European Union countries, using a panel dataset covering the **2010–2024** period.

The objective is to identify the factors associated with renewable energy consumption and test whether the 2021–2022 European energy crisis altered these relationships.

The analysis combines data wrangling, descriptive statistics, data visualization, and fixed-effects panel econometric models.

This project was developed as part of my Master's thesis in Economics, Finance and Public Policy at the University of Cagliari.

## Research Questions

The analysis focuses on two main research questions:

1. Which economic, energy, technological, and climatic factors are associated with renewable energy consumption in European Union countries?
2. Did the 2021–2022 energy crisis alter the relevance of these factors?

## Dataset and Sources

The dataset covers **27 European Union countries observed annually from 2010 to 2024**.

| Feature | Description |
|---|---|
| Unit of observation | Country × year |
| Geographic coverage | 27 EU countries |
| Time period | 2010–2024 |
| Total observations | 405 |
| Observations in regressions | 378 |
| Missing values in final dataset | 0 |
| Format | Excel (.xlsx) |

The reduction in regression observations is due to the inclusion of the one-year lagged CO₂ emissions variable.

### Variables Used

| Variable | Unit of Measurement | Source |
|---|---|---|
| Renewable energy consumption | GWh | Eurostat |
| GDP per capita | Euro | World Bank |
| Energy consumption per capita | Toe/capita | Eurostat |
| Energy productivity | Euro/kgoe | Eurostat |
| R&D expenditure | % of GDP | Eurostat |
| Energy dependence | % | Eurostat |
| CO₂ emissions per capita | Tonnes/capita | World Bank |
| Solar radiation | kWh/m² | ERA5 – Copernicus |
| Wind speed | m/s | ERA5 – Copernicus |
| Average temperature | °C | ERA5 – Copernicus |

**Dependent variable:** renewable energy consumption, measured in GWh and log-transformed in the main specifications.

The final dataset is available in [`dataset.xlsx`](dataset.xlsx), once uploaded to the repository.

---

## Methodology

### Exploratory Data Analysis (EDA)

The first phase of the project includes:

- Building and structuring the panel dataset.
- Analyzing variable distributions.
- Comparing trends across countries and time periods.
- Examining correlations among regressors.
- Identifying potential multicollinearity issues.
- Producing statistical charts and thematic maps.

### Panel Econometric Models

The analysis employs panel models with **country and year fixed effects (Two-Way Fixed Effects)**.

This specification controls for time-invariant structural characteristics across countries as well as common shocks affecting all European countries in a given year.

The dependent variable is log-transformed to address skewness in the energy consumption distribution.

CO₂ emissions per capita are included with a one-year lag to mitigate potential simultaneity bias.

Estimates use **cluster-robust standard errors at the country level (HC1)**.

### Energy Shock Analysis

To examine potential structural shifts in variable relationships, a time dummy is introduced:

- **Pre-shock:** 2010–2021
- **Post-shock:** 2022–2024

The Post dummy is interacted with the regressors of interest to test whether associations changed following the energy shock.

For climatic variables, pre-shock period averages are standardized via z-scores and interacted with the Post dummy.

### Multicollinearity

Multicollinearity is assessed using a correlation matrix and the Variance Inflation Factor (VIF).

GDP per capita exhibits a VIF of **14.25**, exceeding the conventional threshold of 10.

To address this issue, three alternative specifications are estimated, including respectively:

1. GDP per capita.
2. Energy productivity.
3. Energy consumption per capita.

### Robustness Checks

The stability of the findings is tested by:

- Moving the start of the post-shock period forward to 2021.
- Using renewable energy consumption in GWh per million inhabitants as an alternative dependent variable.

---

## Key Findings

### Wind Potential

The most consistent finding relates to wind potential.

In the post-shock period, a one-standard-deviation increase in wind potential is associated with roughly **14%** higher renewable energy consumption, based on coefficients ranging between 0.131 and 0.134 in the log-linear specification.

This association is statistically significant (**p < 0.01**) and holds across robustness checks.

### Solar Radiation and Temperature

No statistically significant differential associations emerge between these climatic variables and renewable energy consumption in the post-shock period.

### CO₂ Emissions

One-year lagged CO₂ emissions per capita show a negative association with moderate statistical significance (**p < 0.10**).

A one-tonne increase in CO₂ emissions per capita is associated with approximately **5–6%** lower renewable energy consumption.

This finding should be interpreted as a statistical association rather than a causal relationship.

### Energy Dependence

No statistically significant association emerges in the pre-shock period.

In the post-shock period, the interaction between energy dependence and the Post dummy yields a positive coefficient, corresponding to roughly **+0.4%** renewable energy consumption per additional percentage point of dependence.

However, statistical significance is limited to specific specifications, so the result cannot be considered robust.

### Other Economic and Technological Variables

GDP per capita, R&D expenditure, energy productivity, and energy consumption per capita do not show statistically significant coefficients across the estimated specifications.

### Summary of Results

| Variable | Finding | Robustness |
|---|---|---|
| Wind potential × Post | Positive association | High |
| Solar radiation × Post | Not significant | — |
| Temperature × Post | Not significant | — |
| Lagged CO₂ per capita | Negative association | Moderate significance |
| Energy dependence × Post | Positive association | Limited |
| GDP per capita | Not significant | — |
| R&D expenditure | Not significant | — |
| Energy productivity | Not significant | — |
| Energy consumption per capita | Not significant | — |

---

## Visualizations

The project includes statistical and cartographic visualizations to illustrate cross-country differences in Europe and variable evolution over time.

### Variable Correlations

The correlation matrix highlights key relationships among regressors and provides a preliminary assessment of potential multicollinearity issues.

![Correlation Matrix](figures/01_matrice_correlazione.png)

### Energy Dependence in the European Union

Geographic distribution of energy dependence, measured as the percentage of energy needs met by net imports.

![EU Energy Dependence](figures/02_mappa_dipendenza_energetica.png)

### R&D Expenditure: Pre- and Post-Shock Comparison

Distribution of R&D expenditure across the pre- and post-shock periods.

### Geographic Distribution of R&D Expenditure

Cross-country comparison of R&D expenditure across European Union member states.

![R&D Expenditure Map](figures/04_mappa_spesa_rd.png)

### Renewable Energy Consumption: Pre- and Post-Shock

Comparison of average renewable energy consumption between the 2010–2021 and 2022–2024 periods, broken down by country.

![Renewable Energy Consumption Comparison](figures/05_consumo_rinnovabili_pre_post.png)

---

## Applied Skills

This project required applying competencies across several areas of Data Analysis:

**Data Management**
- Collecting and integrating data from multiple sources.
- Building a balanced panel dataset.
- Data cleaning, transformation, and validation.
- Handling time variables and lagged terms.

**Statistical Analysis**
- Descriptive statistics.
- Correlation analysis.
- Multicollinearity diagnostics.
- Coefficient interpretation and statistical significance testing.

**Econometric Modeling**
- Fixed-effects panel regressions.
- Controlling for unobserved heterogeneity.
- Interaction models.
- Cluster-robust standard errors.
- Robustness checks.

**Data Visualization**
- Creating statistical charts.
- Cross-sectional and longitudinal comparisons.
- Visualizing correlation structures.
- Designing thematic maps.
- Communicating quantitative findings.

**Primary Software:** R.

---

## Limitations

The findings should be interpreted while taking the following methodological limitations into account:

- **Geographic aggregation:** Country-level data does not capture regional or local disparities.
- **Omitted variables:** The model does not directly include indicators of institutional quality or national energy policies.
- **Shock definition:** Modeling the energy crisis as a binary time break simplifies a complex economic phenomenon.
- **Explanatory power:** The estimated specifications yield R² values ranging between 0.05 and 0.16.
- **Causal interpretation:** Estimated coefficients reflect statistical associations and do not necessarily identify causal effects.

---

## Data Sources

The data used in this project comes from:

- **Eurostat:** energy, economic, and R&D indicators.
- **World Bank:** macroeconomic indicators and CO₂ emissions.
- **Copernicus Climate Change Service (ECMWF):** ERA5 climatic data.

The final dataset is the result of integrating and processing these primary sources.

## Author

**Alberto Marchi**

