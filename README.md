
# Statistical Analysis & Predictive Modeling in R

### Business Analytics | Statistical Inference | Predictive Modeling

## Project Overview

This project demonstrates statistical analysis and predictive modeling using R. It explores customer lending data, evaluates statistical hypotheses, compares groups, and develops linear and logistic regression models.

The analysis also includes professor evaluation data and paired cereal product ratings.

## Datasets

| Dataset | Records | Purpose |
|---|---:|---|
| Loan.csv | 51 | Customer lending and credit analysis |
| Eval.csv | 463 | Professor evaluation analysis |
| Cerl.csv | 30 | Paired product rating analysis |

## Analytical Approach

### 1. Exploratory Data Analysis
- Descriptive statistics
- Histograms and distribution analysis
- Skewness and coefficient of variation
- Probability calculations
- Confidence intervals

### 2. Statistical Hypothesis Testing
- One-sample t-test
- Chi-square test
- One-proportion test
- Welch two-sample t-test
- Paired t-test

### 3. Predictive Modeling

**Linear Regression**
- Analyzed loan amount using credit card balance and total income.
- Evaluated model significance and R-squared.
- Generated loan amount predictions.

**Logistic Regression**
- Modeled loan term classification (36 or 60 months).
- Used total income and credit utilization as predictors.
- Calculated predicted probabilities.

## Selected Results

| Analysis | Result |
|---|---:|
| Employment Length CV | 0.7085 |
| Loan Amount Test p-value | 0.0006381 |
| Debt-to-Income Test p-value | 0.01769 |
| Loan Purpose vs Term p-value | 0.4895 |
| Evaluation Test p-value | 0.0151 |
| Paired Cereal Test p-value | 0.0106 |
| Linear Regression R-squared | 0.3582 |
| Logistic Prediction Probability | 0.7414 |

These are results from the original educational analysis and should be interpreted in the context of the sample and model assumptions.

## Tools & Technologies

- R
- RStudio
- Statistical Analysis
- Exploratory Data Analysis
- Hypothesis Testing
- Linear Regression
- Logistic Regression
- Data Visualization

## Project Structure

```text
statistical-analysis-predictive-modeling-r/
│
├── README.md
├── R/
│   └── analysis.R
├── data/
│   └── README.md
├── figures/
├── outputs/
└── PUBLICATION_NOTES.md
```

## Key Skills Demonstrated

Statistical Reasoning | R Programming | Data Analysis | Hypothesis Testing | Predictive Modeling | Business Decision Support

## Academic Information

**Course:** BANL 6100 – Business Analytics  
**Institution:** University of New Haven  
**Project Type:** Individual Final Exam Project

---

*Applying statistical methods and predictive analytics to support data-driven business decisions.*
