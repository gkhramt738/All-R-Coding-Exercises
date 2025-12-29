---
  title: "Assignment 2 Notebook Group 6"
author: "James Bermeo, Kelsey Donofrio, George Khramtchenko"
date: "9/14/2025"
output: html_document
toc: true
number_sections: false
toc_float: true
---

library(ISwR)

#Problem 1
ranChosenWomanHasAllergy <- 1/3 # The probability a woman chosen at random has an allergy
ranChosenManHasAllergy <- 1/5 # The probability a man chosen at random has an allergy
ranChosenPersonIsWoman <- 1/2 # The probability a person chosen at random is a woman
probabilityBeingMan <- 1 - ranChosenPersonIsWoman # The probability a person chosen being a man 

## Problem 1a) What is the probability that a randomly chosen person has some allergy?
probabilityRanPersonHasAllergy <- (ranChosenWomanHasAllergy * ranChosenPersonIsWoman) + (ranChosenManHasAllergy * probabilityBeingMan)
paste("Proability a randomly chosen person has some allergy: ", round(probabilityRanPersonHasAllergy, digits = 3))

## Problem 1b) Suppose a person in the community is chosen at random and has some allergy. What is the chance this person is a woman?
probabilityWomanHasAllergy <- (ranChosenWomanHasAllergy * ranChosenPersonIsWoman) / probabilityRanPersonHasAllergy
paste("Proability a randomly chosen person is a woman and has some allergy: ", round(probabilityWomanHasAllergy, digits = 3))

## Problem 1c) Suppose now that the probability that a randomly chosen person is a woman is equal to 2/3
## and the other values remain the same; what is the new probability that a randomly chosen
## person has some allergy?
ranChosenWomanHasAllergy <- 2/3
probabilityRanPersonHasAllergy <- (ranChosenWomanHasAllergy * ranChosenPersonIsWoman) + (ranChosenManHasAllergy * probabilityBeingMan)
paste("Recalculate the proability a randomly chosen person has some allergy based on one new value: ", round(probabilityRanPersonHasAllergy, digits = 3))

#Problem 2
P_G <- 0.80 #customers with good credit
P_R <- 0.20 #customers with risky credit
P_O_Good <- 0.15 #customer with good credit who are overdue
P_O_Risky <- 0.60 #customer with risky credit who are overdue

## Problem 2a) What percentage of overdue accounts are held by customers in the “risky” credit category?
P_O <- P_O_Good * P_G + P_O_Risky * P_R #probability of total overdue
P_R_being_O <- (P_O_Risky * P_R) / P_O
cat(P_R_being_O * 100, "%\n")

## Problem 2b) What percentage of non-overdue accounts are held by customers in the “good” credit” category?
P_NO_G <- 0.85 #non-overdue good credit accounts
P_NO_R <- .40 #non-overdue risky credit accounts
P_NO <- P_NO_G * P_G + P_NO_R * P_R
cat(P_NO)
P_G_being_NO <- P_NO_G * P_G / P_NO
cat(P_G_being_NO * 100, "%\n")

#Problem 3
P_SF <- 0.2
P_RP <- 0.1
P_NP <- 0.75 #stands for neither preference of game type

##Problem 3a) What is the probability that a person likes both science-fiction movies and role-playing games?
P_Complement <- 1 - P_NP
L_SF_and_RP <- P_SF + P_RP - P_Complement # SF + RP = error?
cat((L_SF_and_RP) * 100,"%\n")

## Problem 3b) What is the conditional probability that a person likes science-fiction movies given that (s)he like roleplaying games?
RP_Conditional <- L_SF_and_RP / P_RP
cat((RP_Conditional) * 100,"%\n")

## Problem 3c) Are the events liking science-fiction and liking role-playing games independent?
# Answer: No, the events are not independent because the conditional probability does not equal the probability of someone being a fan of science-fiction
SF_Independent <- P_SF * P_RP
cat(SF_Independent * 100, "%\n")

#Problem 4
## Problem 4a) Create a function called unstableGeoMean, which takes as argument a vector of values, and
## returns the geometric mean, using the standard formula which is the nth root of the product
## of the values in the vector.
unstableGeoMean <- function(vectorOfValues) {
  numOfTotalVectorElements = length(vectorOfValues)
  productOfVectorElements <- prod(vectorOfValues)
  
  geometricMean <- productOfVectorElements^(1/numOfTotalVectorElements)
  paste("The geometric mean utilising the unstable function: ", geometricMean)
}
  
## Problem 4b) Create another function called stableGeoMean, which takes as argument a vector of values,and return the geometric mean, using the log and exponential transformation described above.
stableGeoMean <- function(vectorOfValues) {
  geometricMean <- exp(mean(log(vectorOfValues)))
  paste("The geometric mean utilising the stable function: ", geometricMean)
}

## Problem 4c) Test the validity of your functions by creating a vector called x.10 which contains the numbers
## 1 through 10, and see that both functions print the same value.
x.10 <- c(1:10)
print("Check that unstableGeoMean() and stableGeoMean() functions return identical values: ")
unstableGeoMean(x.10)
stableGeoMean(x.10)

## Problem 4d) What happens if you define a vector called x.1000, which contains the numbers 1 through
## 1000, and apply both functions? Explain.
x.1000 <- c(1:1000)
unstableGeoMean(x.1000)
stableGeoMean(x.1000)

# Answer: When using a vector called x.1000, the stableGeoMean function produces a result of 369.4917,
#         while the unstableGeoMean function produces an infinite result. This occurs likely due to 
#         the product becoming too large for the machine to display as it cannot store the value.
#         As such, due to the nature of the unstable function, an infinite result occurs.  