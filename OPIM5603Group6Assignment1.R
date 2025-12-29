---
  title: "OPIM 5603 Stats. in B. A. SEC714-1258 Assignment 1"
author: "Kelsey Donofrio, James Bermeo, George Khramtchenko"
date: "09/07/2025"
output:
  html_document:
  toc: true
number_sections: false
toc_float: true
---
  
library(ISwR)

# Chunk 1 -----------------------------------------------
# Problem 1
## Problem 1a.
my_first_variable <- 35

## Problem 1b 
my_second_variable <- signif(my_first_variable / 9, 3) 

## Problem 1c
print(my_second_variable) 

## Problem 1d 
my_third_variable <- floor(my_second_variable) 

## Problem 1e
print(my_third_variable)

# Chunk 2 -----------------------------------------------
## Problem 2a
set.seed(8675309) 

## Problem 2b
plot(rnorm(n = 20, sd = 10, mean = 500))

# Problem 2
extractedAge <- stroke$age

## Problem 2a
hist(extractedAge)

## Problem 2b
mybreaks <- seq(0, 100, length.out = 7)
hist(extractedAge, breaks = mybreaks)

## Problem 2c
hist(extractedAge, breaks = mybreaks, main = "Age Histogram")  

## Problem 2d
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age")

## Problem 2e
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age of Patients", col = "blue")

## Problem 2f
myColors <- c("deeppink", "darkturquoise", "springgreen3", "thistle1","lavender", "tomato")

## Problem 2g
# Replaces the contents of myColors with a vector containing values 1-6 followed by plot regeneration.
myColors <- 1:6 
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age of Patients", col = myColors) 

## Problem 2h
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age of Patients", col = myColors, freq = FALSE)

# Problem 3
## Problem 3a
is.na(stroke$coma)
print(stroke$coma[759:761])
print(is.na(stroke$coma[759:761]))

## Problem 3b
# The observations listed in the following two-by-two table include a total of 816 elements.
table(stroke$coma, stroke$diab)

# The number of elements missing are 13, as the total should be 129.
# They are missing because those are the excluded is.na elements.
length(stroke$coma)

## Problem 3c
# The number of observations consists of the expected 829 elements.
myFirstTable <- table(stroke$coma, stroke$diab, useNA = "always")
print(myFirstTable)

## Problem 3d
round(prop.table(myFirstTable), 3)

## Problem 3e
# Answer: The following command ensures that the sum of the rows equals 1
prop.table(myFirstTable, 1)

# Answer: The following command ensures that the sum of the columns equals 1
prop.table(myFirstTable, 2)
