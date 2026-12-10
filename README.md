
# Technology Growth and GDP per Capita Growth (1970–2000)

This repository contains the data, Stata code, and results for Econ 388 Data Exercise #3. The project examines the relationship between growth in five technology measures and GDP per capita growth across countries from 1970 to 2000. It also compares population-weighted growth rates between developed and non-developed countries.

## Research Overview

The analysis uses annual country-level data to examine whether growth in technology is associated with growth in GDP per capita.

The five technology measures are:
- Electricity production
- Telephone lines
- Passenger cars
- Agricultural tractors
- Television sets

GDP per capita is calculated as real GDP divided by population. Each technology measure is also divided by population before its growth rate is calculated. Annual growth is calculated as:

\[
\text{Growth Rate}_t = \left(\frac{X_{t+1}}{X_t} - 1\right) \times 100
\]

Data from 2001 are included so that growth for 2000 can be calculated.

The regression includes human capital, investment share of GDP, and government consumption share of GDP as controls, along with country and year fixed effects. Standard errors are clustered by country.

For the developed versus non-developed comparison, developed countries are France, Germany, Italy, Japan, the United Kingdom, and the United States. All other countries are classified as non-developed. Average growth rates are weighted by population.

## Data Sources

The analysis uses the following datasets:

1. **Penn World Table (PWT) 10.01** — provides GDP, population, and the control variables.
   - Website: https://www.rug.nl/ggdc/productivity/pwt/
   - File: `pwt1001.dta`

2. **Cross-country Historical Adoption of Technology (CHAT) dataset** — provides the five technology measures.
   - Website: https://data.nber.org/data-appendix/w15319/
   - File: `chat.dta`

The Stata do-file standardizes country names before merging the datasets by country and year.

## Repository Contents

| File | Description |
|---|---|
| `README.md` | Describes the project, data sources, and repository contents. |
| `dataexercise3.do` | Stata do-file that imports and cleans the datasets, calculates growth rates, produces comparisons and graphs, and runs the regression. |
| `dataexercise3.txt` | Stata log file containing the commands and output from the analysis. |
| `pwt1001.dta` | Raw Penn World Table 10.01 dataset. |
| `chat.dta` | Raw CHAT technology dataset. |
| `Memo 3.pdf` | Final memo describing the research question, data, empirical strategy, results, and conclusions. |
| `panel_clean.dta` | Cleaned country-year panel dataset produced by the do-file. |
| `fig_gdp_growth.pdf` | Graph comparing population-weighted GDP per capita growth between developed and non-developed countries. |

## How to Reproduce the Analysis

1. Download the PWT 10.01 and CHAT datasets from the links above, if they are not already included in the repository.
2. Place `pwt1001.dta`, `chat.dta`, and `dataexercise3.do` in the same working directory.
3. Open Stata and set the working directory to that folder.
4. Run the entire `dataexercise3.do` file.

The do-file uses the raw datasets to create the cleaned panel dataset, calculate summary statistics and population-weighted averages, export the GDP growth graph, and estimate the fixed-effects regression. The log file records the Stata commands and results.

**Note:** The do-file should use relative file paths or a working-directory setting rather than a computer-specific absolute path so the analysis can run on another computer.

## Main Outputs

The analysis produces:

- `panel_clean.dta`: Country-year data with GDP per capita, technology measures, growth rates, and control variables.
- `fig_gdp_growth.pdf`: Population-weighted GDP per capita growth comparison for developed and non-developed countries.
- Regression estimates of the relationship between technology growth and GDP per capita growth, with country and year fixed effects and standard errors clustered by country.

See the memo for the interpretation of the regression results, comparison between developed and non-developed countries, limitations, and suggested future research.
