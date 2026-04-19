# --- Project: Data Analysis with R ---
# Student: Sakthivel Rajendran

# a) Create a new project in R studio (File > New Project)
# b) Import the dataset 
install.packages("readr") # Run this once in console if not installed
library(readr)
df <- read_csv("chicago_police.csv", n_max = 5000)
# c) Display the first 6 rows of the dataset
head(df)

# d) Give the dimensions of the dataset
dim(df)

# e) Display the names of the variables.
names(df)

# f) Display basic statistical measures. Interpret.
summary(df)
# Interpret: Shows the average and range of values like District or Year.

# g) Create a boxplot of a numerical variable. Interpret.
boxplot(df$District)
# Interpret: The center line is the median district; circles are outliers.

# h) Create the same boxplot with a title and without outliers.
boxplot(df$District, main="Police District Distribution", outline=FALSE)

# i) Determine variance and standard deviation. Interpret.
var(df$District, na.rm=TRUE)
sd(df$District, na.rm=TRUE)
# Interpret: SD shows how much the districts vary from the average location.

# j) Specify number of rows you are interested in and display them
df[1:10, ] # Displaying first 10 rows

# k) Define 5 conditions and display the rows 
df[df$Arrest == "true", ]          # Cond 1: Arrest made
df[df$District == 1, ]             # Cond 2: District 1
df[df$Domestic == "false", ]       # Cond 3: Non-domestic
df[df$Beat > 500, ]                # Cond 4: High beat area
df[df$Year == 2024, ]              # Cond 5: Recent year

# l) Choose two variables and study the correlation
cor(df$District, df$Ward, use="complete.obs")

# m) Find two correlated variables and extract linear regression. Interpret.
model_simple <- lm(District ~ Ward, data=df)
plot(df$Ward, df$District, main="Ward vs District")
abline(model_simple, col="red")

# Interpret: The line shows the trend between ward and district numbers.

# n) Categorized variable count 
# Note: Use backticks if there is a space in the name
table(df$`Primary Type`) 

# o) Pie chart and barplot
# Check if "Arrest" has a space too (e.g., df$Arrest or df$`Arrest`)
par(mfrow=c(1,2)) 
pie(table(df$`Primary Type`), main="Crime Types Pie")
barplot(table(df$`Primary Type`), main="Crime Types Bar")
par(mfrow=c(1,1))

# p) Calculate the covariance. Interpret.
cov(df$District, df$Ward, use="complete.obs")
# Interpret: Positive covariance means Ward and District move together.

# q) Add a new column with a calculation
df$District_ID <- df$District * 10

# r) Create a function of your choice and call it.
my_calc <- function(x) { return(x + 5) }
my_calc(10)


# s) Multiple linear regression and VIF. Interpret.
library(car) # Ensure you installed this first!
multi_model <- lm(District ~ Ward + Year, data=df)
# --- Project: Data Analysis with R ---
# t) Write a function for prediction
predict_crime <- function(w, y) {
  new_data <- data.frame(Ward=w, Year=y)
  return(predict(multi_model, new_data))
}

# u) Call this function to make some prediction
predict_crime(w = 10, y = 2025)
