# 🛒 Market Basket Analysis

Discover product association rules from transaction data using the **Apriori algorithm**.  
This project uses the **Groceries dataset** from the `arules` package to uncover product combinations often bought together.

---

## 📌 Overview
The **Market Basket Analysis** technique helps retailers identify product associations and improve cross-selling strategies.  
In this project:
- We load transaction data from the `arules` package.
- Apply the **Apriori algorithm** to find association rules.
- Sort and filter rules based on lift, support, and confidence.
- Visualize rules using **arulesViz**.

---

## 📂 Dataset
**Source:** `arules` package – `Groceries` dataset.  
- Contains 9,835 transactions from a real-world grocery store.
- Sparse binary matrix format.

---

## 🛠️ Features Used
- **Transactions**: Sets of items purchased together.
- **Support**: Frequency of an itemset in transactions.
- **Confidence**: Likelihood that items are bought together.
- **Lift**: Strength of the rule compared to random chance.

---

## 🧪 Steps & Methodology
1. **Load Dataset** – Import Groceries transaction data.
2. **Data Exploration** – Inspect structure and summary.
3. **Model Building** – Use the Apriori algorithm with:
   - Support ≥ 0.01
   - Confidence ≥ 0.3
   - Minimum 2 items per rule
4. **Sorting & Filtering** – Sort rules by lift; extract rules for specific items.
5. **Visualization** – Create scatterplots, graphs, and grouped matrix plots.
6. **Export** – Save rules to CSV for later analysis.

---

## 📊 Output
- **CSV file**: `association_rules.csv` containing all generated rules.
- **Visualizations**:
  - Scatterplot of rules by support, confidence, lift.
  - Network graph of associated items.
  - Grouped matrix of top rules.

---

## 💻 Requirements
R ≥ 4.0  
Packages:
```r
install.packages(c("arules", "arulesViz", "tidyverse"))
```

---

## 🚀 Run the Project
1. Clone the repo or copy the script.
2. Open `market_basket_analysis.R` in RStudio.
3. Run the script – rules will be generated and visualized.

```r
source("market_basket_analysis.R")
```

---

## 📌 Project Structure
```
market-basket-analysis/
│
├── market_basket_analysis.R   # Main R script
├── README.md                  # Project documentation
└── association_rules.csv      # Generated rules (after running script)
```

---

## 🎯 Skills Practiced
- Association Rule Mining
- Data Exploration in R
- Apriori Algorithm
- Data Visualization with arulesViz
- Recommender Systems
