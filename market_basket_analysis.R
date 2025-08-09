# 🛒 Market Basket Analysis in R
# Goal: Discover product association rules from transaction data

# Install required packages (run once)
packages <- c("arules", "arulesViz", "tidyverse")
installed_packages <- rownames(installed.packages())
for (p in packages) {
  if (!(p %in% installed_packages)) {
    install.packages(p, dependencies = TRUE)
  }
}

library(arules)
library(arulesViz)
library(tidyverse)

# ------------------------------------------------------
# 📂 Load Groceries dataset from arules package
# ------------------------------------------------------
data("Groceries")
summary(Groceries)

# ------------------------------------------------------
# 🔍 Inspect first few transactions
# ------------------------------------------------------
inspect(Groceries[1:5])

# ------------------------------------------------------
# ⚙️ Apply Apriori Algorithm
# ------------------------------------------------------
rules <- apriori(Groceries, 
                 parameter = list(supp = 0.01,    # Minimum support 1%
                                  conf = 0.3,     # Minimum confidence 30%
                                  minlen = 2))    # At least 2 items in rule

# View rules summary
summary(rules)

# Sort rules by lift
rules_sorted <- sort(rules, by = "lift", decreasing = TRUE)

# View top rules
inspect(rules_sorted[1:10])

# ------------------------------------------------------
# 🎯 Filter rules (example: rhs contains 'whole milk')
# ------------------------------------------------------
milk_rules <- subset(rules_sorted, rhs %in% "whole milk")
inspect(milk_rules)

# ------------------------------------------------------
# 📊 Visualization
# ------------------------------------------------------
# Scatter plot of rules
plot(rules_sorted[1:20], method = "scatterplot", jitter = 0)

# Graph-based visualization
plot(rules_sorted[1:20], method = "graph", control = list(type = "items"))

# Grouped matrix visualization
plot(rules_sorted[1:20], method = "grouped")

# ------------------------------------------------------
# 💾 Save rules to CSV
# ------------------------------------------------------
rules_df <- as(rules_sorted, "data.frame")
write.csv(rules_df, "association_rules.csv", row.names = FALSE)

cat("✅ Market Basket Analysis completed. Rules saved to association_rules.csv\n")
