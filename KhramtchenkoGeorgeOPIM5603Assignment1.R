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
## Create a chunk and do the following:
## Create a variable called my_first_variable and assign it value 35. 
my_first_variable <- 35

## Problem 2b. In one R command, create a variable called my_second_variable and assign it to my_first_variable divided by 9, rounded to 3 significant digits. 
my_second_variable <- signif(my_first_variable / 9, 3) 

## Problem 2c. Print the value stored in my_second_variable. 
print(my_second_variable) 

## Problem 2d. In one R command, create a variable called my_third_variable, and use the floor function in R to round my_second_variable down to the nearest integer. 
my_third_variable <- floor(my_second_variable) 

## Problem 2e. Print the value stored in my_third_variable. 
print(my_third_variable)

# Chunk 2 -----------------------------------------------
## Problem 2a. Create another chunk and do the following: set the R seed to 8675309. 
set.seed(8675309) 

## Problem 2b. Plot a series of 20 numbers randomly drawn from the normal distribution with standard deviation 10 and mean 500. 
plot(rnorm(n = 20, sd = 10, mean = 500))

# Problem 2
# Create a vector called extractedAge, set it equal to the age column of the data frame stroke in package ISwR
extractedAge <- stroke$age

## Problem 2a.
## The basic command for creating a histogram is hist(x), where x is a vector of numerical values.
## Create a histogram of the extractedAge vector.
hist(extractedAge)

## Problem 2b.
## R automatically calculates where breaks should be a histogram.
## It is often the case that the user want to specify exactly where the breaks should be.
## The histogram, in this case, uses 11 breaks by default, but this will change
## based on the data provided as an argument. To make your own breaks, create a vector
## called myBreaks of length 7 where the first element is 0, the last element is 100,
## and the internal elements are equally spaced between successive values.
## Add another argument to the histogram command which is called breaks and
## set it equal to myBreaks. This should change the histogram to having 6 sections
mybreaks <- seq(0, 100, length.out = 7)
hist(extractedAge, breaks = mybreaks)

## Problem 2c.
## Building on the chart from the previous subproblem, add a title called “Age Histogram”, and regenerate the plot
hist(extractedAge, breaks = mybreaks, main = "Age Histogram")  

## Problem 2d.
## Building on the chart from the previous subproblem, add descriptive x-label text, by setting the xlab argument.
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age")

## Problem 2e.
## Building on the chart from the previous subproblem, add color to the graph by setting the col argument to ”blue”.
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age of Patients", col = "blue")

## Problem 2f.
## Colors in histograms can also be set by specifying the color for each bar.
## Create a vector called myColors, and set it to the 6 colors of your choice, specified by textual name.
## You can search for the names of colors that R accepts, or access this link:
## http://www.stat.columbia.edu/~tzheng/files/Rcolor.pdf
myColors <- c("deeppink", "darkturquoise", "springgreen3", "thistle1","lavender", "tomato")

## Problem 2g.
## It can be cumbersome to list each color by name.
## Alternatively, you can create a vector of integer values, and R will automatically pick colors for you.
## Replace the contents of myColors you created in the previous subproblem
## by a vector containing values 1, 2, 3, 4, 5, 6, and regenerate the plot.

# Replaces the contents of myColors with a vector containing values 1-6 followed by plot regeneration.
myColors <- 1:6 
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age of Patients", col = myColors) 

## Problem 2h.
## As we discussed in class, a histogram can either be a frequency or density histogram.
## The argument that sets this is call freq, which by default is set to TRUE.
## Change this argument to FALSE, and regenerate the plot.
hist(extractedAge, breaks = mybreaks, main = "Age Histogram", xlab = "Age of Patients", col = myColors, freq = FALSE)

# Problem 3
## Problem 3a.
## R uses the special character NA to represent when data is missing. The function is.na takes
## as argument a value, and reports if it equals NA or not. Practice using this function by using
## the coma column in the stroke data frame in the ISwR package. Print the values that are
## stored in the coma column in index 759, 760, and 761. Now, print the values that result from
## applying the is.na function to these elements of the coma data frame.
## Provide an explanation of the results.

# Practice using the is.na function by using the coma column in the stroke data frame in the ISwR package
is.na(stroke$coma)

# Print the values that are stored in the coma column in index 759, 760, 761 without applying the is.na function
print(stroke$coma[759:761])

# Print the values that are stored in the coma column in index 759, 760, 761 with application of the is.na function
print(is.na(stroke$coma[759:761]))

## Problem 3b.
## R has a built-in function for creating contingency tables called table. Use the function table
## to create a contingency table using the columns of stroke called coma and diab. The first
## argument should be the coma column and the second argument should be the diab column.
## How many observations are listed? Compare this with the length of the vector stroke$coma.
## Why do you think elements are missing?

# The observations listed in the following two by two table include a total of 816 elements.
table(stroke$coma, stroke$diab)

# The number of elements missing are 13, as the total should be 129.
# They are missing because those are the excluded is.na elements.
length(stroke$coma)

## Problem 3c.
## You can add categories in a contingency table for NA values by setting the argument useNA =
## "always" in the function table. Create a variable called myFirstTable and store the result
## of the command in the variable. Print myFirstTable. How many observations are reported now?

# The number of observations consists of the expected 829 elements.
myFirstTable <- table(stroke$coma, stroke$diab, useNA = "always")
print(myFirstTable)

## Problem 3d.
## As discussed in class, you may want to see the table as percentage values as opposed to raw
## numbers. This is done by applying the prop.table function to the table variable. Type
## the command prop.table(myFirstTable). The result of this shows the frequency of each
## element in the total table. The precision of the printed values are a bit too exact —print the
## results rounded to 3 decimal places.

# Round the results to 3 decimal places
round(prop.table(myFirstTable), 3)

## Problem 3e.
## As discussed in class, you may want to view a contingency table with proportions where the
## proportions on each row or column sum to 1. This is done by setting the second argument in
## the prop.table function to 1 or 2. Which option ensures that the sum of the rows equals 1?
## Which option ensures that the sum of the columns equals 1?

# Answer: The following command ensures that the sum of the rows equals 1
prop.table(myFirstTable, 1)

# Answer: The following command ensures that the sum of the columns equals 1
prop.table(myFirstTable, 2)
