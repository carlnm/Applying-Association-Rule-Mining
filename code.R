install.packages("arules")
install.packages("arulesViz")

library(arules)

data("Groceries")
summary(Groceries)

rules <- apriori(Groceries, parameter = list(supp = 0.01, conf = 0.2))
inspect(head(rules))

rules_lift <- sort(rules, by="lift", decreasing = TRUE)
inspect(head(rules_lift))

library(arulesViz)
plot(rules_lift[1:20], method = "graph")

plot(rules_lift[1:20], method = "scatterplot")