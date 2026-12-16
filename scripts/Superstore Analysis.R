# ============================================================
# PROJECT 2: SUPERSTORE SALES & PROFIT ANALYSIS
# ============================================================

# Project Objective:
# Analyze retail sales and profitability to identify
# business trends, performance issues, and opportunities
# for improvement.

# Dataset: Sample Superstore
# Observations: 9,994
# Variables: 21

# Tools: R, RStudio, Power BI
# Portfolio: GitHub

# ============================================================
# SECTION 0: DATA IMPORT AND VALIDATION
# ============================================================

# PURPOSE:
# Import the Sample Superstore dataset into R.
#
# During the initial exploration, I discovered 15 records
# with missing Sales, Quantity, Discount, and Profit values.
#
# Investigation of the original CSV file revealed that
# these values were present in the source data.
#
# ROOT CAUSE:
# The original import used comment.char = "#".
#
# Some product names contain the # character.
# For example:
# "Ampad #10 Peel & Seel Holiday Envelopes"
#
# R interpreted the # character as the beginning of a
# comment, causing the remaining values on those lines
# to be ignored.
#
# SOLUTION:
# Setting comment.char = "" prevents R from treating
# the # character as a comment indicator.
#
# BUSINESS RELEVANCE:
# Incorrect data imports can produce inaccurate business
# metrics and misleading conclusions.
#
# Validating source data before cleaning helps prevent
# unnecessary data loss.

# ------------------------------------------------------------
# 0.1 IMPORT DATASET
# ------------------------------------------------------------

# Import the CSV file using the corrected settings.

# Import the Superstore dataset from the project folder.
#
# Using a relative file path makes the project easier
# to reproduce on another computer.
#
# IMPORTANT:
# The CSV must be located in R's working directory.
#
# comment.char = "" prevents the # symbol in product
# names from being interpreted as a comment.

Sample...Superstore <- read.csv(
  "Sample - Superstore.csv",
  comment.char = ""
)

# ------------------------------------------------------------
# 0.2 VERIFY MISSING VALUES
# ------------------------------------------------------------

# Count missing values in each column.
#
# Expected result:
# All 21 variables should contain zero missing values.

colSums(is.na(Sample...Superstore))

# ============================================================
# SECTION 1: DATA EXPLORATION
# ============================================================

# PURPOSE:
# Before analyzing sales and profitability, I need to
# understand the structure and contents of our dataset.
#
# This step helps us identify available variables and
# determine which columns are relevant to our analysis.
#
# BUSINESS RELEVANCE:
# Understanding the dataset allows us to identify important
# business metrics such as sales, profit, discounts, and
# product categories.

# ------------------------------------------------------------
# 1.1 DISPLAY COLUMN NAMES
# ------------------------------------------------------------

# The names() function displays the names of all columns
# (variables) contained in a dataset.
#
# This helps us identify the exact variable names that
# I will reference throughout our analysis.

names(Sample...Superstore)

# ------------------------------------------------------------
# 1.2 EXAMINE DATASET STRUCTURE
# ------------------------------------------------------------

# PURPOSE:
# Examine the structure of the dataset to understand
# how R has classified each variable.
#
# The str() function displays:
# 1. The number of observations and variables.
# 2. The data type assigned to each column.
# 3. Sample values from each variable.
#
# COMMON DATA TYPES:
# chr = Character (text values)
# int = Integer (whole numbers)
# num = Numeric (numbers that may contain decimals)
# Date = Date values
# Factor = Categorical variables
#
# BUSINESS RELEVANCE:
# Correct data types are essential for accurate analysis.
#
# For example:
# Sales and Profit should be numeric so I can calculate
# totals, averages, and other business metrics.
#
# Order.Date should eventually be converted to a date
# format so I can analyze sales trends over time.
#
# This step helps identify potential data preparation
# issues before performing calculations.

str(Sample...Superstore)

# ------------------------------------------------------------
# 1.3 CHECK FOR MISSING VALUES
# ------------------------------------------------------------

# PURPOSE:
# Identify missing values in each column of the dataset.
#
# Missing values are represented by NA in R.
#
# The is.na() function checks whether each value is missing.
#
# The colSums() function counts the number of missing
# values in each column.
#
# BUSINESS RELEVANCE:
# Missing information can affect the accuracy of our
# business analysis.
#
# For example:
# Missing Sales values could cause us to underestimate
# total revenue.
#
# Missing Profit values could affect our understanding
# of overall profitability.
#
# Identifying missing values helps us determine whether
# data cleaning is necessary before analysis.

colSums(is.na(Sample...Superstore))

# ------------------------------------------------------------
# 1.4 INVESTIGATE MISSING VALUES
# ------------------------------------------------------------

# PURPOSE:
# Identify the specific records containing missing values
# in our four key numerical variables.
#
# I previously discovered 15 missing values in:
# Sales, Quantity, Discount, and Profit.
#
# However, I do not yet know whether these missing values
# occur in the same rows or different rows.
#
# The is.na() function identifies missing values.
#
# The | symbol means OR.
# A row is selected if at least one of the four variables
# contains a missing value.
#
# BUSINESS RELEVANCE:
# Examining incomplete records helps us determine whether
# they should be corrected, retained, or removed.
#
# I should never automatically delete missing data
# without first investigating the affected records.

# Identify rows with missing values in key numerical columns.

missing_rows <- Sample...Superstore[
  is.na(Sample...Superstore$Sales) |
    is.na(Sample...Superstore$Quantity) |
    is.na(Sample...Superstore$Discount) |
    is.na(Sample...Superstore$Profit),
]

# Display the number of rows containing at least one
# missing value in the four numerical columns.

nrow(missing_rows)

# Display the affected records for further investigation.

missing_rows

# ============================================================
# SECTION 2: DATA PREPARATION
# ============================================================

# PURPOSE:
# Prepare the dataset for accurate business analysis.
#
# During data exploration, I discovered that Order.Date
# and Ship.Date were imported as character variables.
#
# Dates stored as text can make it difficult to analyze
# monthly trends, yearly performance, and shipping times.
#
# BUSINESS RELEVANCE:
# Proper date formatting allows us to investigate:
# 1. Sales trends over time.
# 2. Monthly and yearly profitability.
# 3. Shipping performance.
# 4. Seasonal patterns in customer purchases.

# ------------------------------------------------------------
# 2.1 CONVERT DATE VARIABLES
# ------------------------------------------------------------

# The as.Date() function converts text into date values.
#
# The format argument tells R how the original dates
# are arranged.
#
# %m = Month
# %d = Day
# %Y = Four-digit year
#
# Our original dates follow the format MM/DD/YYYY.
#
# Example:
# "11/8/2016" becomes 2016-11-08.
#
# Overwrite the original character columns with
# their properly formatted Date equivalents.

Sample...Superstore$Order.Date <- as.Date(
  Sample...Superstore$Order.Date,
  format = "%m/%d/%Y"
)

Sample...Superstore$Ship.Date <- as.Date(
  Sample...Superstore$Ship.Date,
  format = "%m/%d/%Y"
)

# ------------------------------------------------------------
# 2.2 VERIFY DATE CONVERSION
# ------------------------------------------------------------

# Check whether both variables are now classified
# as Date rather than character.

class(Sample...Superstore$Order.Date)

class(Sample...Superstore$Ship.Date)

# Check whether the conversion introduced missing values.
# Both results should be zero.

sum(is.na(Sample...Superstore$Order.Date))

sum(is.na(Sample...Superstore$Ship.Date))

# ------------------------------------------------------------
# 2.3 CHECK FOR DUPLICATE RECORDS
# ------------------------------------------------------------

# PURPOSE:
# Identify records that contain identical values across
# every column in the dataset.
#
# The duplicated() function checks whether a row is
# identical to an earlier row.
#
# It returns:
# TRUE  = The row is a duplicate.
# FALSE = The row is not a duplicate.
#
# The sum() function counts the number of TRUE values.
#
# BUSINESS RELEVANCE:
# Duplicate transactions can potentially inflate
# revenue, profit, and sales volume calculations.
#
# IMPORTANT:
# Multiple records may share the same Order.ID because
# customers can purchase several products in one order.
#
# Therefore, repeated Order.ID values do not automatically
# indicate duplicate transactions.
#
# I will check for completely identical records first.

# Count the number of completely duplicated rows.

sum(duplicated(Sample...Superstore))

# ============================================================
# SECTION 3: BUSINESS PERFORMANCE ANALYSIS
# ============================================================

# PURPOSE:
# Evaluate the overall financial performance of Superstore.
#
# Calculate important business metrics known as
# Key Performance Indicators (KPIs).
#
# These metrics will help us understand the company's
# sales performance, profitability, and efficiency.
#
# BUSINESS RELEVANCE:
# KPIs provide a foundation for identifying business
# strengths, weaknesses, and improvement opportunities.

# ------------------------------------------------------------
# 3.1 CALCULATE TOTAL SALES REVENUE
# ------------------------------------------------------------

# PURPOSE:
# Calculate the total sales revenue generated by Superstore
# across all records in the dataset.
#
# The sum() function adds together all values in a column.
#
# The $ operator selects a specific column from a dataset.
#
# The na.rm = TRUE argument tells R to ignore missing
# values if any are present.
#
# Although our dataset currently contains no missing
# values, including na.rm = TRUE makes the calculation
# more robust.
#
# BUSINESS RELEVANCE:
# Total sales revenue measures the value of sales generated.
#
# This KPI provides a starting point for evaluating
# business performance and comparing sales across
# product categories, regions, and time periods.

# Calculate total sales revenue.

total_sales <- sum(
  Sample...Superstore$Sales,
  na.rm = TRUE
)

# Display total sales revenue.

total_sales

# ------------------------------------------------------------
# 3.2 CALCULATE TOTAL PROFIT
# ------------------------------------------------------------

# PURPOSE:
# Calculate the total profit generated by Superstore
# across all transactions in the dataset.
#
# Profit represents the amount earned after accounting
# for the costs reflected in the dataset's Profit column.
#
# Unlike Sales, which measures revenue, Profit helps
# us evaluate the financial performance of the business.
#
# The sum() function adds all values in the Profit column.
#
# Negative profit values represent losses.
#
# These losses are included in the calculation because
# they reduce the company's overall profitability.
#
# BUSINESS RELEVANCE:
# Comparing total profit with total sales helps us
# understand whether strong revenue translates into
# positive financial performance.
#
# Later, I will calculate profit margin to evaluate
# how efficiently the company converts sales into profit.

# Calculate total profit.

total_profit <- sum(
  Sample...Superstore$Profit,
  na.rm = TRUE
)

# Display total profit.

total_profit

# ------------------------------------------------------------
# 3.3 CALCULATE OVERALL PROFIT MARGIN
# ------------------------------------------------------------

# PURPOSE:
# Calculate the percentage of total sales revenue
# that Superstore retains as profit.
#
# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# The / operator performs division.
# The * operator performs multiplication.
#
# Multiplying by 100 converts the result into
# a percentage.
#
# BUSINESS RELEVANCE:
# Profit margin measures how efficiently a business
# converts sales revenue into profit.
#
# A higher profit margin generally indicates that
# a larger percentage of revenue remains as profit.
#
# A lower profit margin may indicate higher costs,
# excessive discounts, or less profitable products.
#
# IMPORTANT:
# A positive overall profit margin does not mean
# every product, category, or region is profitable.
#
# I will investigate these differences later.

# Calculate overall profit margin.

profit_margin <- (total_profit / total_sales) * 100

# Display profit margin as a percentage.
#
# The round() function limits the number of decimal
# places displayed.
#
# The value 2 means round to two decimal places.

round(profit_margin, 2)

# ------------------------------------------------------------
# 3.4 CALCULATE TOTAL UNITS SOLD
# ------------------------------------------------------------

# PURPOSE:
# Calculate the total number of product units sold
# across all transactions in the Superstore dataset.
#
# The Quantity column represents the number of units
# purchased in each transaction record.
#
# The sum() function adds together all quantities.
#
# BUSINESS RELEVANCE:
# Total units sold helps us understand sales volume.
#
# This metric is different from total sales revenue.
#
# For example:
# A business might sell many inexpensive products
# and generate less revenue than a business selling
# fewer expensive products.
#
# Comparing sales volume with revenue and profit
# helps identify differences in product performance.
#
# IMPORTANT:
# Total units sold is not the same as the number
# of customer orders.
#
# A single order can contain multiple products
# and multiple units of each product.

# Calculate total units sold.

total_units <- sum(
  Sample...Superstore$Quantity,
  na.rm = TRUE
)

# Display total units sold.

total_units

# ------------------------------------------------------------
# 3.5 CALCULATE TOTAL UNIQUE ORDERS
# ------------------------------------------------------------

# PURPOSE:
# Determine the total number of unique customer orders
# recorded in the Superstore dataset.
#
# IMPORTANT:
# Each row represents an order line containing a product.
#
# Multiple rows can share the same Order.ID because
# customers may purchase several products in one order.
#
# Therefore, counting dataset rows would overestimate
# the number of individual customer orders.
#
# The unique() function identifies distinct values.
#
# The length() function counts how many values exist
# in the resulting collection.
#
# Combining these functions allows us to count the
# number of distinct Order.ID values.
#
# BUSINESS RELEVANCE:
# Total orders helps us understand purchasing activity.
#
# I can later combine total orders with sales revenue
# to calculate Average Order Value (AOV).
#
# Average Order Value measures the average amount
# of revenue generated per customer order.

# Calculate the number of unique orders.

total_orders <- length(
  unique(Sample...Superstore$Order.ID)
)

# Display total unique orders.

total_orders

# ------------------------------------------------------------
# 3.6 CALCULATE AVERAGE ORDER VALUE (AOV)
# ------------------------------------------------------------

# PURPOSE:
# Calculate the average sales revenue generated
# per unique customer order.
#
# FORMULA:
# Average Order Value = Total Sales / Total Orders
#
# Total Sales represents the sum of all sales revenue.
#
# Total Orders represents the number of unique
# Order.ID values in the dataset.
#
# BUSINESS RELEVANCE:
# Average Order Value helps businesses understand
# how much customers spend per order.
#
# AOV can be used to evaluate purchasing patterns
# and identify opportunities to increase revenue.
#
# For example:
# Businesses may investigate whether product bundles
# or cross-selling opportunities could increase AOV.
#
# IMPORTANT:
# Average Order Value is not the same as average
# revenue per product or average customer spending.
#
# A customer may place multiple orders.
#
# This calculation uses the total sales and unique
# orders previously calculated in Sections 3.1 and 3.5.

# Calculate Average Order Value.

average_order_value <- total_sales / total_orders

# Display Average Order Value rounded to two
# decimal places for easier interpretation.

round(average_order_value, 2)

# ------------------------------------------------------------
# 3.7 CALCULATE TOTAL UNIQUE CUSTOMERS
# ------------------------------------------------------------

# PURPOSE:
# Determine how many unique customers purchased
# products from Superstore.
#
# The Customer.ID column contains an identifier
# assigned to each customer.
#
# Some customers may appear multiple times because
# they placed more than one order.
#
# Therefore, counting every row would overestimate
# the number of individual customers.
#
# The unique() function identifies distinct
# Customer.ID values.
#
# The length() function counts those unique values.
#
# BUSINESS RELEVANCE:
# Understanding the number of unique customers helps
# evaluate the size of the customer base.
#
# This metric can also support future analyses of:
# 1. Average revenue per customer.
# 2. Repeat purchasing behavior.
# 3. Customer segment performance.
# 4. Customer purchasing patterns.
#
# IMPORTANT:
# Total customers and total orders are different.
#
# One customer can place multiple orders.

# Calculate the number of unique customers.

total_customers <- length(
  unique(Sample...Superstore$Customer.ID)
)

# Display total unique customers.

total_customers

# ------------------------------------------------------------
# 3.8 CALCULATE AVERAGE REVENUE PER CUSTOMER
# ------------------------------------------------------------

# PURPOSE:
# Calculate the average amount of sales revenue generated
# per unique customer across the entire dataset.
#
# FORMULA:
# Average Revenue per Customer = Total Sales / Customers
#
# Total Sales represents all recorded sales revenue.
#
# Total Customers represents the number of distinct
# Customer.ID values in the dataset.
#
# BUSINESS RELEVANCE:
# This KPI helps evaluate the average revenue contribution
# of each customer.
#
# It can support future investigations into:
# 1. Customer purchasing behavior.
# 2. Revenue concentration among customers.
# 3. Differences between customer segments.
#
# IMPORTANT:
# This metric does not mean every customer spent
# the same amount.
#
# Some customers may have purchased substantially
# more than others.
#
# This is a historical average across the dataset,
# not a monthly or annual customer revenue figure.

# Calculate average revenue per customer.

average_customer_revenue <- total_sales / total_customers

# Display the result rounded to two decimal places.

round(average_customer_revenue, 2)

# ============================================================
# SECTION 4: PRODUCT CATEGORY PERFORMANCE
# ============================================================

# PURPOSE:
# Analyze how different product categories contribute
# to Superstore's overall business performance.
#
# BUSINESS RELEVANCE:
# Understanding category performance helps businesses
# identify which product groups generate the most revenue.
#
# Later, I will compare category sales with profitability
# to determine whether high revenue also produces
# strong financial results.

# ------------------------------------------------------------
# 4.1 CALCULATE TOTAL SALES BY CATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Calculate total sales revenue for each product category.
#
# The aggregate() function summarizes data by groups.
#
# In this calculation:
#
# Sales ~ Category tells R to group sales by category.
#
# data specifies the dataset being analyzed.
#
# FUN = sum tells R to add the sales values within
# each category.
#
# BUSINESS RELEVANCE:
# Comparing category revenue helps identify the
# largest contributors to total company sales.
#
# IMPORTANT:
# High sales revenue does not necessarily mean
# high profitability.
#
# I will investigate category profit separately.

# Calculate total sales by category.

sales_by_category <- aggregate(
  Sales ~ Category,
  data = Sample...Superstore,
  FUN = sum
)

# Sort categories from highest to lowest sales.
#
# order() determines the sorting order.
#
# The minus sign (-) sorts numerical values
# in descending order.

sales_by_category <- sales_by_category[
  order(-sales_by_category$Sales),
]

# Display the results.

sales_by_category

# ------------------------------------------------------------
# 4.2 CALCULATE TOTAL PROFIT BY CATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Calculate the total profit generated by each
# product category in the Superstore dataset.
#
# While sales revenue measures the amount of money
# generated from purchases, profit measures the
# financial gain or loss recorded in the dataset.
#
# The aggregate() function groups observations
# according to a specified variable.
#
# In this calculation:
#
# Profit ~ Category tells R to group profit
# values by product category.
#
# data identifies the dataset being analyzed.
#
# FUN = sum adds together all profit values
# within each category.
#
# BUSINESS RELEVANCE:
# Comparing profit across categories helps us
# determine which product groups contribute
# the most to overall profitability.
#
# IMPORTANT:
# A category with high sales may generate
# relatively low profit.
#
# This can occur when products have lower
# margins, higher costs, or larger discounts.
#
# I will investigate these possibilities
# as our analysis progresses.

# Calculate total profit by category.

profit_by_category <- aggregate(
  Profit ~ Category,
  data = Sample...Superstore,
  FUN = sum
)

# Sort categories from highest to lowest profit.
#
# The order() function determines the sorting order.
#
# The negative sign (-) sorts numerical values
# from largest to smallest.

profit_by_category <- profit_by_category[
  order(-profit_by_category$Profit),
]

# Display the results.

profit_by_category

# ------------------------------------------------------------
# 4.3 CALCULATE PROFIT MARGIN BY CATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Calculate the profit margin for each product category.
#
# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Profit margin measures the percentage of sales revenue
# that remains as profit.
#
# BUSINESS RELEVANCE:
# Comparing profit margins helps us evaluate how
# efficiently each product category generates profit.
#
# A category may generate substantial revenue but
# contribute relatively little profit.
#
# This analysis helps identify categories that may
# require further investigation.
#
# IMPORTANT:
# Low profit margins do not automatically indicate
# poor management or excessive discounts.
#
# Additional analysis is necessary to understand
# the underlying causes.

# ------------------------------------------------------------
# COMBINE CATEGORY SALES AND PROFIT
# ------------------------------------------------------------

# The merge() function combines two datasets using
# a common variable.
#
# Here, Category is the common variable shared by
# sales_by_category and profit_by_category.
#
# The resulting dataset contains:
# Category, Sales, and Profit.

category_performance <- merge(
  sales_by_category,
  profit_by_category,
  by = "Category"
)

# ------------------------------------------------------------
# CALCULATE CATEGORY PROFIT MARGIN
# ------------------------------------------------------------

# Create a new column called Profit.Margin.
#
# Divide each category's profit by its sales
# and multiply by 100 to calculate the percentage.

category_performance$Profit.Margin <- (
  category_performance$Profit /
    category_performance$Sales
) * 100

# Round profit margins to two decimal places.

category_performance$Profit.Margin <- round(
  category_performance$Profit.Margin,
  2
)

# Sort categories from highest to lowest profit margin.

category_performance <- category_performance[
  order(-category_performance$Profit.Margin),
]

# Display the completed category performance table.

category_performance

# ------------------------------------------------------------
# 4.3 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 1: FURNITURE HAS LOW OVERALL PROFITABILITY
#
# Our category-level analysis revealed the following:
#
# CATEGORY PERFORMANCE:
#
# Technology:
# Total Sales: $836,154.00
# Total Profit: $145,454.95
# Profit Margin: 17.40%
#
# Office Supplies:
# Total Sales: $719,047.00
# Total Profit: $122,490.80
# Profit Margin: 17.04%
#
# Furniture:
# Total Sales: $741,999.80
# Total Profit: $18,451.27
# Profit Margin: 2.49%
#
# INTERPRETATION:
# Furniture generated approximately $742,000 in
# sales revenue but achieved a profit margin of
# only 2.49%.
#
# This is substantially lower than Technology
# (17.40%) and Office Supplies (17.04%).
#
# Although Furniture generated more revenue than
# Office Supplies, it produced significantly
# less profit.
#
# BUSINESS IMPLICATION:
# Furniture's low profit margin suggests that
# this category warrants further investigation.
#
# Potential factors include:
#
# 1. Unprofitable product subcategories.
# 2. Discounting patterns.
# 3. Differences in product-level profitability.
# 4. Regional performance.
#
# IMPORTANT:
# These are potential explanations, not
# confirmed causes.
#
# Further analysis is required before making
# specific business recommendations.

# ------------------------------------------------------------
# 4.4 ANALYZE FURNITURE SUBCATEGORY PROFITABILITY
# ------------------------------------------------------------

# PURPOSE:
# Investigate why the Furniture category has a
# significantly lower profit margin than the other
# product categories.
#
# Our previous analysis found:
#
# Technology Profit Margin: 17.40%
# Office Supplies Profit Margin: 17.04%
# Furniture Profit Margin: 2.49%
#
# BUSINESS QUESTION:
# Which Furniture subcategories generate the most
# profit, and which contribute the least?
#
# BUSINESS RELEVANCE:
# Identifying underperforming subcategories helps
# narrow our investigation.
#
# A category may contain profitable and unprofitable
# product groups.
#
# Negative profit values indicate that a subcategory
# generated an overall loss.
#
# IMPORTANT:
# I should not assume that discounts or operating
# costs caused low profitability without further
# investigation.

# ------------------------------------------------------------
# FILTER THE FURNITURE CATEGORY
# ------------------------------------------------------------

# The subset() function selects records that meet
# a specified condition.
#
# Here, I selected only records where Category
# equals "Furniture".
#
# The == operator means "is equal to".
#
# I store the filtered records in a new dataset
# called furniture_data.
#
# This does not change our original dataset.

furniture_data <- subset(
  Sample...Superstore,
  Category == "Furniture"
)

# ------------------------------------------------------------
# CALCULATE PROFIT BY FURNITURE SUBCATEGORY
# ------------------------------------------------------------

# The aggregate() function groups Furniture records
# by Sub.Category.
#
# FUN = sum calculates total profit within each group.

furniture_profit <- aggregate(
  Profit ~ Sub.Category,
  data = furniture_data,
  FUN = sum
)

# ------------------------------------------------------------
# SORT SUBCATEGORIES BY PROFIT
# ------------------------------------------------------------

# Sort from highest to lowest total profit.
#
# This makes it easier to identify profitable
# and unprofitable Furniture subcategories.

furniture_profit <- furniture_profit[
  order(-furniture_profit$Profit),
]

# Display the results.

furniture_profit

# ------------------------------------------------------------
# 4.4 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 1: FURNITURE HAS LOW OVERALL PROFITABILITY
#
# Our category-level analysis revealed that Furniture
# generated approximately $742,000 in sales revenue.
#
# However, Furniture produced only $18,451 in profit,
# resulting in a profit margin of 2.49%.
#
# By comparison:
#
# Technology Profit Margin: 17.40%
# Office Supplies Profit Margin: 17.04%
# Furniture Profit Margin: 2.49%
#
# INTERPRETATION:
# Furniture generates substantial revenue but converts
# a much smaller percentage of sales into profit.
#
# This suggests that Furniture requires additional
# investigation to identify potential profitability issues.


# FINDING 2: TABLES AND BOOKCASES GENERATE LOSSES
#
# Our Furniture subcategory analysis revealed:
#
# Chairs Profit:       $26,590.17
# Furnishings Profit:  $13,059.14
# Bookcases Profit:    -$3,472.56
# Tables Profit:       -$17,725.48
#
# INTERPRETATION:
# Chairs and Furnishings contribute positively
# to Furniture's overall profitability.
#
# However, Tables and Bookcases generate losses.
#
# Combined, these two subcategories account for
# approximately $21,198 in losses.
#
# These losses offset profits generated by
# Chairs and Furnishings.
#
# BUSINESS IMPLICATION:
# Tables and Bookcases should be investigated
# to understand their negative profitability.
#
# Potential factors to examine include:
#
# 1. Discounting patterns.
# 2. Differences in product-level profitability.
# 3. Sales volume and revenue.
# 4. Regional performance.
#
# IMPORTANT:
# These are possible explanations, not confirmed causes.
# Further analysis is necessary before making
# specific business recommendations.

# ------------------------------------------------------------
# 4.5 CALCULATE FURNITURE SUBCATEGORY PROFIT MARGINS
# ------------------------------------------------------------

# PURPOSE:
# Compare sales revenue, total profit, and profit margin
# across the four Furniture subcategories.
#
# BUSINESS QUESTION:
# Which Furniture subcategories generate the highest
# and lowest profit margins?
#
# BUSINESS RELEVANCE:
# Profit margin measures how efficiently a product
# subcategory converts sales revenue into profit.
#
# A subcategory can generate substantial revenue
# while producing very little profit.
#
# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# IMPORTANT:
# Negative profit margins indicate that a subcategory
# generated an overall loss during the period analyzed.


# ------------------------------------------------------------
# STEP 1: CALCULATE SALES BY FURNITURE SUBCATEGORY
# ------------------------------------------------------------

# The aggregate() function groups sales by Sub.Category.
#
# FUN = sum adds all sales values within each group.
#
# I used furniture_data, which contains only records
# belonging to the Furniture category.

furniture_sales <- aggregate(
  Sales ~ Sub.Category,
  data = furniture_data,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 2: COMBINE SALES AND PROFIT
# ------------------------------------------------------------

# The merge() function combines two datasets.
#
# Here, I combined furniture_sales with furniture_profit.
#
# The by argument identifies the common column
# used to match records.
#
# Our resulting dataset will contain:
# Sub.Category, Sales, and Profit.

furniture_performance <- merge(
  furniture_sales,
  furniture_profit,
  by = "Sub.Category"
)


# ------------------------------------------------------------
# STEP 3: CALCULATE PROFIT MARGIN
# ------------------------------------------------------------

# Divide profit by sales and multiply by 100.
#
# Store the result in a new column named Profit.Margin.

furniture_performance$Profit.Margin <- (
  furniture_performance$Profit /
    furniture_performance$Sales
) * 100


# ------------------------------------------------------------
# STEP 4: ROUND PROFIT MARGINS
# ------------------------------------------------------------

# The round() function limits results to two
# decimal places for easier interpretation.

furniture_performance$Profit.Margin <- round(
  furniture_performance$Profit.Margin,
  2
)


# ------------------------------------------------------------
# STEP 5: SORT RESULTS
# ------------------------------------------------------------

# Sort subcategories from highest to lowest
# profit margin.
#
# The negative sign creates descending order.

furniture_performance <- furniture_performance[
  order(-furniture_performance$Profit.Margin),
]


# ------------------------------------------------------------
# STEP 6: DISPLAY RESULTS
# ------------------------------------------------------------

# Display sales, profit, and profit margin
# for each Furniture subcategory.

furniture_performance

# ------------------------------------------------------------
# 4.5 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 3: FURNITURE PROFITABILITY VARIES BY SUBCATEGORY
#
# PURPOSE:
# Interpret the sales, profit, and profit margin
# results for each Furniture subcategory.
#
# SUBCATEGORY PERFORMANCE:
#
# Furnishings:
# Sales: $91,705.16
# Profit: $13,059.14
# Profit Margin: 14.24%
#
# Chairs:
# Sales: $328,449.10
# Profit: $26,590.17
# Profit Margin: 8.10%
#
# Bookcases:
# Sales: $114,880.00
# Profit: -$3,472.56
# Profit Margin: -3.02%
#
# Tables:
# Sales: $206,965.53
# Profit: -$17,725.48
# Profit Margin: -8.56%
#
# INTERPRETATION:
#
# Furnishings achieved the highest profit margin
# among Furniture subcategories at 14.24%.
#
# Chairs generated the highest total profit,
# although their profit margin was lower at 8.10%.
#
# Bookcases and Tables generated negative
# profit margins.
#
# Tables performed the worst, recording an
# overall profit margin of -8.56%.
#
# BUSINESS IMPLICATION:
#
# Furniture's low overall profitability is
# associated with losses in Tables and Bookcases.
#
# These subcategories should be prioritized
# for further investigation.
#
# NEXT ANALYTICAL QUESTION:
#
# Are higher discount levels associated with
# lower profitability in Furniture?
#
# IMPORTANT:
#
# The current results establish differences
# in profitability across subcategories.
#
# They do not establish the causes of those
# differences.
#
# Additional analysis is required before
# recommending specific business changes.

# ------------------------------------------------------------
# 4.6 ANALYZE AVERAGE DISCOUNTS BY FURNITURE SUBCATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Calculate the average discount applied to transactions
# within each Furniture subcategory.
#
# BUSINESS QUESTION:
# Do unprofitable Furniture subcategories have higher
# average discounts than profitable subcategories?
#
# BUSINESS RELEVANCE:
# Discounts reduce the amount customers pay for products.
#
# Higher discounts may be associated with lower profits,
# depending on product costs and other factors.
#
# Understanding discount patterns can help identify
# potential contributors to low profitability.
#
# IMPORTANT:
# An association between discounts and profitability
# does not automatically establish causation.
#
# Additional analysis is required before concluding
# that discounts are responsible for financial losses.


# ------------------------------------------------------------
# STEP 1: CALCULATE AVERAGE DISCOUNT
# ------------------------------------------------------------

# The aggregate() function groups records by Sub.Category.
#
# Discount ~ Sub.Category tells R to calculate discounts
# separately for each Furniture subcategory.
#
# FUN = mean calculates the arithmetic average.
#
# This is the average discount per transaction line,
# not a sales-weighted average discount.

furniture_discounts <- aggregate(
  Discount ~ Sub.Category,
  data = furniture_data,
  FUN = mean
)


# ------------------------------------------------------------
# STEP 2: CONVERT DISCOUNTS TO PERCENTAGES
# ------------------------------------------------------------

# Discount values are stored as decimals.
#
# Example:
# 0.20 represents a 20% discount.
#
# Multiplying by 100 converts decimals to percentages.

furniture_discounts$Discount <- (
  furniture_discounts$Discount * 100
)


# ------------------------------------------------------------
# STEP 3: ROUND DISCOUNT PERCENTAGES
# ------------------------------------------------------------

# Round average discounts to two decimal places.

furniture_discounts$Discount <- round(
  furniture_discounts$Discount,
  2
)


# ------------------------------------------------------------
# STEP 4: SORT RESULTS
# ------------------------------------------------------------

# Sort from highest to lowest average discount.

furniture_discounts <- furniture_discounts[
  order(-furniture_discounts$Discount),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display average discount percentages
# for each Furniture subcategory.

furniture_discounts

# ------------------------------------------------------------
# 4.6 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 4: HIGHER DISCOUNTS COINCIDE WITH LOWER
# PROFITABILITY ACROSS FURNITURE SUBCATEGORIES
#
# PURPOSE:
# Compare average discounts with profit margins
# to identify potential profitability patterns.
#
# RESULTS:
#
# Tables:
# Average Discount: 26.13%
# Profit Margin: -8.56%
#
# Bookcases:
# Average Discount: 21.11%
# Profit Margin: -3.02%
#
# Chairs:
# Average Discount: 17.02%
# Profit Margin: 8.10%
#
# Furnishings:
# Average Discount: 13.83%
# Profit Margin: 14.24%
#
# INTERPRETATION:
#
# Tables and Bookcases have the highest average
# discounts and negative profit margins.
#
# Chairs and Furnishings have lower average
# discounts and positive profit margins.
#
# Across these four subcategories, higher
# average discounts coincide with lower
# overall profit margins.
#
# BUSINESS IMPLICATION:
#
# Discounting may be an important factor
# associated with Furniture's low profitability.
#
# Tables and Bookcases should be prioritized
# for additional discount analysis.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results show an association,
#    not a cause-and-effect relationship.
#
# 2. Average discounts are calculated per
#    transaction line, without sales weighting.
#
# 3. Differences in product costs and product
#    mix may also influence profitability.
#
# 4. Only four Furniture subcategories
#    were compared.
#
# NEXT ANALYTICAL QUESTION:
#
# How does profitability change across
# different discount levels within Furniture?

# ------------------------------------------------------------
# 4.7 ANALYZE PROFITABILITY BY DISCOUNT LEVEL
# ------------------------------------------------------------

# PURPOSE:
# Investigate how Furniture profitability differs
# across various discount levels.
#
# BUSINESS QUESTION:
# Do transactions with higher discounts tend
# to generate lower profit margins?
#
# BUSINESS RELEVANCE:
# Understanding this relationship can help
# identify discounting patterns associated
# with financial losses.
#
# IMPORTANT:
# This analysis identifies associations.
# It does not prove that discounts cause losses.


# ------------------------------------------------------------
# STEP 1: CREATE DISCOUNT GROUPS
# ------------------------------------------------------------

# The cut() function divides numerical values
# into categories based on specified intervals.
#
# I will create five discount groups:
#
# 0% discount
# Greater than 0% through 10%
# Greater than 10% through 20%
# Greater than 20% through 30%
# Greater than 30%
#
# include.lowest = TRUE ensures that zero
# discounts are included in the first group.
#
# right = TRUE includes the upper boundary
# of each interval.

furniture_data$Discount.Group <- cut(
  furniture_data$Discount,
  breaks = c(-0.001, 0, 0.10, 0.20, 0.30, Inf),
  labels = c("0%", "0-10%", "10-20%",
             "20-30%", "Over 30%"),
  include.lowest = TRUE,
  right = TRUE
)


# ------------------------------------------------------------
# STEP 2: SUMMARIZE SALES AND PROFIT
# ------------------------------------------------------------

# Group Furniture records by discount level.
#
# Calculate total Sales and Profit within
# each discount group.
#
# cbind() allows aggregate() to summarize
# multiple numerical variables together.

discount_performance <- aggregate(
  cbind(Sales, Profit) ~ Discount.Group,
  data = furniture_data,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: CALCULATE PROFIT MARGIN
# ------------------------------------------------------------

# Calculate the profit margin for each
# discount group.
#
# FORMULA:
# Profit Margin = (Profit / Sales) * 100
#
# This uses total profit divided by total sales,
# rather than averaging individual profit margins.

discount_performance$Profit.Margin <- round(
  (discount_performance$Profit /
     discount_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 4: DISPLAY RESULTS
# ------------------------------------------------------------

# Display sales, profit, and profit margin
# for each discount group.
#
# Compare the results to identify whether
# higher discount levels are associated
# with weaker profitability.

discount_performance

# ------------------------------------------------------------
# 4.7 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 5: FURNITURE PROFITABILITY DECLINES
# AS DISCOUNT LEVELS INCREASE
#
# PURPOSE:
# Examine the relationship between discount levels
# and profitability within the Furniture category.
#
# RESULTS:
#
# No Discount (0%):
# Sales: $256,025.27
# Profit: $58,133.08
# Profit Margin: 22.71%
#
# Discounts Greater Than 0% Through 10%:
# Sales: $46,634.25
# Profit: $7,111.01
# Profit Margin: 15.25%
#
# Discounts Greater Than 10% Through 20%:
# Sales: $244,189.54
# Profit: $7,684.94
# Profit Margin: 3.15%
#
# Discounts Greater Than 20% Through 30%:
# Sales: $99,470.35
# Profit: -$10,695.32
# Profit Margin: -10.75%
#
# Discounts Greater Than 30%:
# Sales: $95,680.39
# Profit: -$43,782.44
# Profit Margin: -45.76%
#
# INTERPRETATION:
#
# Furniture transactions without discounts
# generated the highest profit margin at 22.71%.
#
# Profit margins decreased across successive
# discount groups.
#
# Transactions with discounts above 20%
# generated negative overall profit margins.
#
# Transactions discounted above 30% recorded
# the largest losses among the discount groups.
#
# BUSINESS IMPLICATION:
#
# Higher discount levels are associated with
# weaker profitability in Furniture.
#
# The business should investigate whether
# its discounting strategy contributes
# to financial losses.
#
# POTENTIAL RECOMMENDATION:
#
# Review discounting practices for Furniture,
# particularly transactions discounted above 20%.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results demonstrate an association,
#    not a causal relationship.
#
# 2. Differences in product costs and product mix
#    may influence profitability.
#
# 3. Discount groups contain different transactions
#    and may have different sales volumes.
#
# 4. Additional analysis is necessary before
#    recommending specific discount restrictions.
#
# NEXT ANALYTICAL QUESTION:
#
# Are the losses associated with high discounts
# concentrated in Tables and Bookcases?

# ------------------------------------------------------------
# 4.8 INVESTIGATE HIGH DISCOUNTS BY FURNITURE SUBCATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Determine which Furniture subcategories contribute
# to losses associated with discounts above 20%.
#
# PREVIOUS FINDING:
# Furniture transactions discounted above 20%
# generated negative overall profit margins.
#
# BUSINESS QUESTION:
# Are these losses concentrated in Tables and Bookcases?
#
# BUSINESS RELEVANCE:
# Identifying where losses occur can help businesses
# prioritize areas for further investigation.
#
# IMPORTANT:
# This analysis examines transactions with discounts
# greater than 20%, not exactly 20%.
#
# The results identify associations and do not
# establish that discounts caused the losses.


# ------------------------------------------------------------
# STEP 1: FILTER HIGH-DISCOUNT TRANSACTIONS
# ------------------------------------------------------------

# The subset() function selects records that meet
# a specified condition.
#
# Discount > 0.20 selects transactions with
# discounts greater than 20%.
#
# The filtered records are stored separately.
#
# Our original dataset remains unchanged.

high_discount_furniture <- subset(
  furniture_data,
  Discount > 0.20
)


# ------------------------------------------------------------
# STEP 2: CALCULATE SALES AND PROFIT BY SUBCATEGORY
# ------------------------------------------------------------

# Group high-discount Furniture transactions
# by Sub.Category.
#
# Calculate total Sales and Profit for each group.

high_discount_performance <- aggregate(
  cbind(Sales, Profit) ~ Sub.Category,
  data = high_discount_furniture,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: CALCULATE PROFIT MARGINS
# ------------------------------------------------------------

# Formula:
# Profit Margin = (Profit / Sales) * 100
#
# Calculate the aggregate profit margin for
# each Furniture subcategory.

high_discount_performance$Profit.Margin <- round(
  (high_discount_performance$Profit /
     high_discount_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 4: SORT BY PROFIT
# ------------------------------------------------------------

# Sort from lowest to highest profit.
#
# This places the largest losses at the top.

high_discount_performance <- high_discount_performance[
  order(high_discount_performance$Profit),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display the sales, profit, and profit margin
# for Furniture transactions discounted above 20%.

high_discount_performance

# ------------------------------------------------------------
# 4.8 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 6: HIGH-DISCOUNT TRANSACTIONS GENERATE
# LOSSES ACROSS ALL FURNITURE SUBCATEGORIES
#
# PURPOSE:
# Identify which Furniture subcategories contribute
# most to losses on transactions discounted above 20%.
#
# RESULTS:
#
# Tables:
# Sales: $89,956.54
# Profit: -$30,698.22
# Profit Margin: -34.13%
#
# Bookcases:
# Sales: $28,544.00
# Profit: -$11,097.76
# Profit Margin: -38.88%
#
# Chairs:
# Sales: $70,005.50
# Profit: -$6,737.12
# Profit Margin: -9.62%
#
# Furnishings:
# Sales: $6,644.70
# Profit: -$5,944.66
# Profit Margin: -89.46%
#
# INTERPRETATION:
#
# All four Furniture subcategories generated
# negative profits on transactions with
# discounts greater than 20%.
#
# Tables generated the largest total losses,
# approximately $30,698.
#
# Furnishings recorded the lowest profit margin
# at -89.46%, despite being profitable overall.
#
# Tables and Bookcases generated approximately
# $41,796 in combined losses.
#
# These two subcategories accounted for
# approximately 77% of the total losses
# among high-discount Furniture transactions.
#
# BUSINESS IMPLICATION:
#
# High-discount transactions warrant investigation
# across all Furniture subcategories.
#
# Tables and Bookcases should receive particular
# attention because of their large total losses.
#
# Furnishings also warrants investigation because
# of its extremely negative high-discount margin.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results demonstrate an association
#    between high discounts and negative profits.
#
# 2. They do not establish that discounts
#    caused the losses.
#
# 3. Product costs, product mix, and other
#    factors may influence profitability.
#
# 4. Subcategories have different sales volumes,
#    so total losses and profit margins provide
#    different perspectives on performance.
#
# NEXT ANALYTICAL QUESTION:
#
# Which individual Furniture products contribute
# most to the observed losses?

# ------------------------------------------------------------
# 4.9 IDENTIFY FURNITURE PRODUCTS WITH THE LARGEST LOSSES
# ------------------------------------------------------------

# PURPOSE:
# Identify individual Furniture products that generate
# the lowest total profit.
#
# BUSINESS QUESTION:
# Which Furniture products contribute the most
# to the category's overall losses?
#
# BUSINESS RELEVANCE:
# Product-level analysis helps identify specific
# items that may require further investigation.
#
# A product can generate substantial sales revenue
# while producing negative profit.
#
# IMPORTANT:
# Negative total profit indicates that a product
# generated an overall loss during the period analyzed.
#
# This analysis does not establish why the loss occurred.


# ------------------------------------------------------------
# STEP 1: CALCULATE SALES AND PROFIT BY PRODUCT
# ------------------------------------------------------------

# The aggregate() function groups records by product.
#
# Product.ID identifies each product.
# Product.Name provides its descriptive name.
#
# Using both variables helps us identify products
# accurately in our results.
#
# FUN = sum calculates total Sales and Profit
# for each product.

furniture_product_performance <- aggregate(
  cbind(Sales, Profit) ~ Product.ID + Product.Name,
  data = furniture_data,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 2: CALCULATE PRODUCT PROFIT MARGINS
# ------------------------------------------------------------

# Formula:
# Profit Margin = (Profit / Sales) * 100
#
# Calculate the overall profit margin for each product.

furniture_product_performance$Profit.Margin <- round(
  (furniture_product_performance$Profit /
     furniture_product_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 3: SORT PRODUCTS BY TOTAL PROFIT
# ------------------------------------------------------------

# Sort products from lowest to highest total profit.
#
# This places the products generating the largest
# overall losses at the top.

furniture_product_performance <- furniture_product_performance[
  order(furniture_product_performance$Profit),
]


# ------------------------------------------------------------
# STEP 4: DISPLAY THE 10 LEAST PROFITABLE PRODUCTS
# ------------------------------------------------------------

# The head() function displays the first rows
# of a dataset.
#
# Because I sorted by ascending profit,
# the first 10 rows represent the products
# with the lowest total profit.
#
# These products are candidates for further
# investigation.

head(furniture_product_performance, 10)

# ------------------------------------------------------------
# 4.9 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 7: TABLE PRODUCTS DOMINATE THE LIST
# OF FURNITURE PRODUCTS WITH THE LARGEST LOSSES
#
# PURPOSE:
# Identify individual Furniture products contributing
# to the category's overall profitability problems.
#
# RESULTS:
#
# Product with the largest total loss:
# Chromcraft Bull-Nose Wood Oval Conference Tables & Bases
#
# Sales: $9,917.64
# Profit: -$2,876.12
# Profit Margin: -29.00%
#
# Other notable products:
#
# Bush Advantage Racetrack Conference Table:
# Profit: -$1,934.40
# Profit Margin: -20.27%
#
# Balt Solid Wood Round Tables:
# Profit: -$1,201.06
# Profit Margin: -18.42%
#
# BoxOffice Meeting Room Tables:
# Profit: -$1,148.44
# Profit Margin: -67.31%
#
# INTERPRETATION:
#
# Eight of the ten products with the lowest
# total profits belong to the Tables subcategory.
#
# This supports our earlier finding that Tables
# are a major contributor to Furniture losses.
#
# The Chromcraft conference tables generated
# the largest total loss among individual products.
#
# BoxOffice meeting tables recorded a particularly
# negative profit margin of -67.31%.
#
# BUSINESS IMPLICATION:
#
# Specific Table products should be prioritized
# for further profitability investigation.
#
# Product-level analysis can help identify
# opportunities for targeted business improvements.
#
# IMPORTANT LIMITATIONS:
#
# 1. Negative profit does not establish the
#    underlying cause of a product's losses.
#
# 2. Product costs, discounts, and regional
#    differences may influence profitability.
#
# 3. Products have different sales volumes.
#
# NEXT ANALYTICAL QUESTION:
#
# Are the least profitable Furniture products
# also receiving high average discounts?

# ------------------------------------------------------------
# 4.10 ANALYZE DISCOUNTS ON LEAST PROFITABLE PRODUCTS
# ------------------------------------------------------------

# PURPOSE:
# Examine average discount levels for the ten
# Furniture products generating the largest losses.
#
# BUSINESS QUESTION:
# Are the least profitable Furniture products
# receiving substantial discounts?
#
# BUSINESS RELEVANCE:
# Product-level discount analysis helps identify
# specific items that may warrant further review.
#
# IMPORTANT:
# A relationship between discounts and losses
# does not prove that discounts caused the losses.


# ------------------------------------------------------------
# STEP 1: CALCULATE AVERAGE DISCOUNT BY PRODUCT
# ------------------------------------------------------------

# The aggregate() function groups transactions
# by Product.ID and Product.Name.
#
# FUN = mean calculates the average discount
# across transaction lines for each product.
#
# This is an unweighted average, meaning each
# transaction line contributes equally.

product_discounts <- aggregate(
  Discount ~ Product.ID + Product.Name,
  data = furniture_data,
  FUN = mean
)


# ------------------------------------------------------------
# STEP 2: CONVERT DISCOUNTS TO PERCENTAGES
# ------------------------------------------------------------

# Multiply discount values by 100 to convert
# decimals into percentages.
#
# Example:
# 0.25 becomes 25%.

product_discounts$Discount <- round(
  product_discounts$Discount * 100,
  2
)


# ------------------------------------------------------------
# STEP 3: COMBINE PRODUCT PERFORMANCE AND DISCOUNTS
# ------------------------------------------------------------

# The merge() function combines the product
# profitability results with average discounts.
#
# Product.ID and Product.Name are used to
# match records accurately.

product_discount_analysis <- merge(
  furniture_product_performance,
  product_discounts,
  by = c("Product.ID", "Product.Name")
)


# ------------------------------------------------------------
# STEP 4: SORT PRODUCTS BY TOTAL PROFIT
# ------------------------------------------------------------

# Sort from lowest to highest total profit.
#
# This places the products with the largest
# overall losses at the top.

product_discount_analysis <- product_discount_analysis[
  order(product_discount_analysis$Profit),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY THE 10 LEAST PROFITABLE PRODUCTS
# ------------------------------------------------------------

# Display the ten products with the lowest
# total profit, including their average discounts.
#
# The resulting table contains:
# Product.ID, Product.Name, Sales, Profit,
# Profit.Margin, and Discount.
#
# Discount is expressed as a percentage.

head(product_discount_analysis, 10)

# ------------------------------------------------------------
# 4.10 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 8: THE LEAST PROFITABLE FURNITURE PRODUCTS
# HAVE SUBSTANTIAL AVERAGE DISCOUNTS
#
# PURPOSE:
# Examine discount patterns among the ten Furniture
# products generating the largest total losses.
#
# RESULTS:
#
# All ten products had average discounts
# of at least 20%.
#
# Chromcraft Conference Tables:
# Total Profit: -$2,876.12
# Profit Margin: -29.00%
# Average Discount: 28.00%
#
# Bush Racetrack Conference Table:
# Total Profit: -$1,934.40
# Average Discount: 35.00%
#
# BoxOffice Meeting Room Tables:
# Total Profit: -$1,148.44
# Profit Margin: -67.31%
# Average Discount: 48.33%
#
# O'Sullivan Bookcase:
# Total Profit: -$975.10
# Average Discount: 42.14%
#
# INTERPRETATION:
#
# The ten Furniture products generating the
# largest losses also received substantial
# average discounts.
#
# Chromcraft Conference Tables generated
# the largest total loss.
#
# BoxOffice Meeting Room Tables had the
# highest average discount among these products.
#
# These results are consistent with our earlier
# observation that higher discounts are associated
# with weaker Furniture profitability.
#
# BUSINESS IMPLICATION:
#
# Superstore should investigate discounting
# practices for its least profitable products.
#
# Product-level reviews may help identify
# opportunities to improve profitability.
#
# IMPORTANT LIMITATIONS:
#
# 1. These products were selected because they
#    generated the largest losses.
#
# 2. The results do not establish that discounts
#    caused those losses.
#
# 3. Average discounts are calculated across
#    transaction lines without sales weighting.
#
# 4. Product costs, product mix, and other
#    factors may influence profitability.
#
# 5. A comparison with profitable products
#    is needed to provide additional context.
#
# NEXT ANALYTICAL QUESTION:
#
# How do discount levels differ between
# profitable and unprofitable Furniture products?

# ------------------------------------------------------------
# 4.11 COMPARE PROFITABLE AND UNPROFITABLE PRODUCTS
# ------------------------------------------------------------

# PURPOSE:
# Compare average discounts between profitable
# and unprofitable Furniture products.
#
# BUSINESS QUESTION:
# Do products generating overall losses receive
# higher average discounts than profitable products?
#
# BUSINESS RELEVANCE:
# This analysis provides a broader comparison
# than examining only the ten least profitable products.
#
# IMPORTANT:
# Products are classified using their total profit
# across all recorded transactions.
#
# This analysis identifies associations and
# does not establish causation.


# ------------------------------------------------------------
# STEP 1: CLASSIFY PRODUCTS BY PROFITABILITY
# ------------------------------------------------------------

# The ifelse() function assigns values based
# on whether a condition is TRUE or FALSE.
#
# Products with total Profit >= 0 are classified
# as Profitable.
#
# Products with total Profit < 0 are classified
# as Unprofitable.
#
# Products with exactly zero profit are included
# in the Profitable group for this comparison.

product_discount_analysis$Profit.Status <- ifelse(
  product_discount_analysis$Profit >= 0,
  "Profitable",
  "Unprofitable"
)


# ------------------------------------------------------------
# STEP 2: CALCULATE AVERAGE DISCOUNT BY PROFIT STATUS
# ------------------------------------------------------------

# The aggregate() function groups products
# by their profitability classification.
#
# FUN = mean calculates the average discount
# across products within each group.
#
# IMPORTANT:
# Each product contributes equally to this average,
# regardless of its number of transactions or sales.
#
# Discount is already expressed as a percentage.

discount_by_profit_status <- aggregate(
  Discount ~ Profit.Status,
  data = product_discount_analysis,
  FUN = mean
)


# ------------------------------------------------------------
# STEP 3: ROUND RESULTS
# ------------------------------------------------------------

# Round average discounts to two decimal places.

discount_by_profit_status$Discount <- round(
  discount_by_profit_status$Discount,
  2
)


# ------------------------------------------------------------
# STEP 4: COUNT PRODUCTS IN EACH GROUP
# ------------------------------------------------------------

# The table() function counts the number of
# products in each profitability group.
#
# This helps us understand the size of each group.

product_status_counts <- table(
  product_discount_analysis$Profit.Status
)


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display average discounts by profitability status.

discount_by_profit_status

# Display the number of products in each group.

product_status_counts

# ------------------------------------------------------------
# 4.11 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 9: UNPROFITABLE FURNITURE PRODUCTS
# HAVE HIGHER AVERAGE DISCOUNTS
#
# PURPOSE:
# Compare average discount levels between
# profitable and unprofitable Furniture products.
#
# RESULTS:
#
# Profitable Products:
# Number of Products: 259
# Average Discount: 13.42%
#
# Unprofitable Products:
# Number of Products: 124
# Average Discount: 25.77%
#
# Total Products Analyzed: 383
#
# DIFFERENCE:
#
# Unprofitable products had average discounts
# 12.35 percentage points higher than
# profitable products.
#
# INTERPRETATION:
#
# Furniture products generating overall losses
# received substantially higher average
# discounts than profitable products.
#
# This finding supports our earlier observations
# that higher discount levels are associated
# with weaker Furniture profitability.
#
# BUSINESS IMPLICATION:
#
# Superstore should investigate discounting
# practices among unprofitable Furniture products.
#
# Particular attention should be given to
# products receiving substantial discounts
# while consistently generating losses.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results demonstrate an association,
#    not a causal relationship.
#
# 2. Products were classified using their
#    total recorded profit.
#
# 3. Products with exactly zero profit were
#    included in the Profitable group.
#
# 4. Average discounts were calculated
#    without weighting by sales or transactions.
#
# 5. Product costs, sales volume, and product
#    mix may influence profitability.
#
# NEXT ANALYTICAL QUESTION:
#
# Does the relationship between discounts
# and profitability remain consistent
# across different Furniture subcategories?

# ------------------------------------------------------------
# 4.12 COMPARE DISCOUNTS WITHIN FURNITURE SUBCATEGORIES
# ------------------------------------------------------------

# PURPOSE:
# Compare average discounts between profitable and
# unprofitable products within each Furniture subcategory.
#
# BUSINESS QUESTION:
# Do unprofitable products have higher average discounts
# than profitable products within the same subcategory?
#
# BUSINESS RELEVANCE:
# Comparing products within the same subcategory helps
# us investigate whether the discount-profitability
# relationship appears across different product groups.
#
# IMPORTANT:
# Products are classified using their total profit
# across all recorded transactions.
#
# Average discounts are calculated equally across
# products rather than weighted by sales.
#
# This analysis identifies associations, not causation.


# ------------------------------------------------------------
# STEP 1: CALCULATE PRODUCT-LEVEL PERFORMANCE
# ------------------------------------------------------------

# Group Furniture transactions by:
# 1. Subcategory
# 2. Product ID
#
# Calculate total profit for each product.

subcategory_product_profit <- aggregate(
  Profit ~ Sub.Category + Product.ID,
  data = furniture_data,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 2: CALCULATE AVERAGE PRODUCT DISCOUNTS
# ------------------------------------------------------------

# Calculate the average discount for each product
# within its Furniture subcategory.

subcategory_product_discount <- aggregate(
  Discount ~ Sub.Category + Product.ID,
  data = furniture_data,
  FUN = mean
)


# ------------------------------------------------------------
# STEP 3: COMBINE PROFIT AND DISCOUNT DATA
# ------------------------------------------------------------

# Merge the two summaries using Sub.Category
# and Product.ID as matching variables.

subcategory_comparison <- merge(
  subcategory_product_profit,
  subcategory_product_discount,
  by = c("Sub.Category", "Product.ID")
)


# ------------------------------------------------------------
# STEP 4: CLASSIFY PRODUCT PROFITABILITY
# ------------------------------------------------------------

# Products with positive total profit are Profitable.
#
# Products with negative total profit are Unprofitable.
#
# Products with exactly zero profit are classified
# separately as Break-even.

subcategory_comparison$Profit.Status <- ifelse(
  subcategory_comparison$Profit > 0,
  "Profitable",
  ifelse(
    subcategory_comparison$Profit < 0,
    "Unprofitable",
    "Break-even"
  )
)


# ------------------------------------------------------------
# STEP 5: COMPARE AVERAGE DISCOUNTS
# ------------------------------------------------------------

# Group products by Furniture subcategory
# and profitability classification.
#
# Calculate the average discount for each group.
#
# Multiply by 100 to express discounts as percentages.

subcategory_discount_results <- aggregate(
  Discount ~ Sub.Category + Profit.Status,
  data = subcategory_comparison,
  FUN = mean
)

subcategory_discount_results$Discount <- round(
  subcategory_discount_results$Discount * 100,
  2
)


# ------------------------------------------------------------
# STEP 6: COUNT PRODUCTS IN EACH GROUP
# ------------------------------------------------------------

# Count how many distinct products belong to
# each subcategory and profitability group.
#
# This provides context for interpreting
# the average discount percentages.

subcategory_product_counts <- aggregate(
  Product.ID ~ Sub.Category + Profit.Status,
  data = subcategory_comparison,
  FUN = length
)

# Rename the count column for clarity.

names(subcategory_product_counts)[3] <- "Product.Count"


# ------------------------------------------------------------
# STEP 7: COMBINE RESULTS
# ------------------------------------------------------------

# Merge average discounts and product counts
# into one summary table.

subcategory_discount_summary <- merge(
  subcategory_discount_results,
  subcategory_product_counts,
  by = c("Sub.Category", "Profit.Status")
)


# ------------------------------------------------------------
# STEP 8: DISPLAY RESULTS
# ------------------------------------------------------------

# Display average discounts and product counts
# for each Furniture subcategory.

subcategory_discount_summary

# ------------------------------------------------------------
# 4.12 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 10: UNPROFITABLE PRODUCTS HAVE HIGHER
# AVERAGE DISCOUNTS WITHIN EVERY FURNITURE SUBCATEGORY
#
# PURPOSE:
# Compare average discounts between profitable
# and unprofitable products within each subcategory.
#
# RESULTS:
#
# BOOKCASES:
# Profitable Products: 17
# Average Discount: 13.86%
#
# Unprofitable Products: 32
# Average Discount: 25.82%
#
# Discount Difference: 11.96 percentage points
#
# CHAIRS:
# Profitable Products: 64
# Average Discount: 16.03%
#
# Unprofitable Products: 23
# Average Discount: 19.04%
#
# Discount Difference: 3.01 percentage points
#
# FURNISHINGS:
# Profitable Products: 158
# Average Discount: 11.81%
#
# Unprofitable Products: 24
# Average Discount: 28.04%
#
# Discount Difference: 16.23 percentage points
#
# TABLES:
# Profitable Products: 14
# Average Discount: 20.37%
#
# Unprofitable Products: 43
# Average Discount: 28.41%
#
# Discount Difference: 8.04 percentage points
#
# INTERPRETATION:
#
# Unprofitable products had higher average
# discounts than profitable products within
# all four Furniture subcategories.
#
# Furnishings showed the largest discount
# difference at 16.23 percentage points.
#
# Chairs showed the smallest difference
# at 3.01 percentage points.
#
# Tables had 43 unprofitable products
# compared with only 14 profitable products.
#
# BUSINESS IMPLICATION:
#
# The relationship between higher discounts
# and weaker profitability appears across
# all four Furniture subcategories.
#
# This suggests that discounting practices
# deserve further investigation throughout
# the Furniture category.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results show an association,
#    not a causal relationship.
#
# 2. Products were classified based on
#    their total recorded profit.
#
# 3. Average discounts were calculated
#    equally across products.
#
# 4. Differences in product costs, sales
#    volume, and other factors may influence
#    profitability.
#
# 5. Additional analysis is necessary before
#    recommending changes to discount policies.
#
# NEXT ANALYTICAL QUESTION:
#
# Do geographic differences contribute
# to Furniture's profitability problems?

# ------------------------------------------------------------
# 4.13 ANALYZE FURNITURE PROFITABILITY BY REGION
# ------------------------------------------------------------

# PURPOSE:
# Compare Furniture sales, profit, and profit margins
# across the geographic regions in our dataset.
#
# BUSINESS QUESTION:
# Which regions generate the highest and lowest
# Furniture profits?
#
# BUSINESS RELEVANCE:
# Geographic analysis helps businesses identify
# differences in financial performance by location.
#
# Regions with negative profits may require
# additional investigation.
#
# IMPORTANT:
# Regional profitability differences do not
# automatically indicate why those differences exist.
#
# Factors such as product mix, discounting patterns,
# and sales volume may influence regional performance.


# ------------------------------------------------------------
# STEP 1: CALCULATE SALES AND PROFIT BY REGION
# ------------------------------------------------------------

# The aggregate() function groups Furniture records
# according to their geographic Region.
#
# cbind() allows us to summarize Sales and Profit
# together.
#
# FUN = sum calculates total Sales and Profit
# within each region.

furniture_region_performance <- aggregate(
  cbind(Sales, Profit) ~ Region,
  data = furniture_data,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 2: CALCULATE REGIONAL PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate the profit margin for each region.
#
# This allows us to compare profitability
# across regions with different sales volumes.

furniture_region_performance$Profit.Margin <- round(
  (furniture_region_performance$Profit /
     furniture_region_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 3: SORT REGIONS BY TOTAL PROFIT
# ------------------------------------------------------------

# The order() function sorts the results.
#
# The negative sign sorts profits from
# highest to lowest.
#
# Regions generating the largest profits
# will appear first.

furniture_region_performance <- furniture_region_performance[
  order(-furniture_region_performance$Profit),
]


# ------------------------------------------------------------
# STEP 4: DISPLAY RESULTS
# ------------------------------------------------------------

# Display Furniture sales, profit, and profit margin
# for each geographic region.

furniture_region_performance

# ------------------------------------------------------------
# 4.13 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 11: FURNITURE PROFITABILITY VARIES BY REGION
#
# PURPOSE:
# Compare Furniture sales, profit, and profit margins
# across Superstore's geographic regions.
#
# RESULTS:
#
# WEST:
# Sales: $252,612.70
# Profit: $11,504.95
# Profit Margin: 4.55%
#
# SOUTH:
# Sales: $117,298.70
# Profit: $6,771.21
# Profit Margin: 5.77%
#
# EAST:
# Sales: $208,291.20
# Profit: $3,046.17
# Profit Margin: 1.46%
#
# CENTRAL:
# Sales: $163,797.20
# Profit: -$2,871.05
# Profit Margin: -1.75%
#
# INTERPRETATION:
#
# West generated the highest total Furniture profit.
#
# South achieved the highest Furniture profit margin
# despite generating the lowest sales revenue.
#
# East generated a relatively low profit margin
# of 1.46%.
#
# Central was the only region to generate an
# overall Furniture loss.
#
# BUSINESS IMPLICATION:
#
# Furniture profitability challenges vary
# across geographic regions.
#
# Central should be prioritized for further
# investigation because of its negative profit.
#
# East also warrants attention because of
# its relatively low profit margin.
#
# POTENTIAL FACTORS TO INVESTIGATE:
#
# 1. Regional discounting patterns.
# 2. Furniture subcategory performance.
# 3. State-level profitability.
# 4. Differences in product mix.
#
# IMPORTANT LIMITATIONS:
#
# 1. Regional differences do not establish
#    the underlying causes of profitability.
#
# 2. Regions have different sales volumes.
#
# 3. Product mix and discounting practices
#    may influence regional performance.
#
# 4. Additional analysis is necessary before
#    making geographic business recommendations.
#
# NEXT ANALYTICAL QUESTION:
#
# Which states contribute most to Furniture's
# profitability problems in the Central region?

# ------------------------------------------------------------
# 4.14 ANALYZE CENTRAL REGION FURNITURE PROFITABILITY
# ------------------------------------------------------------

# PURPOSE:
# Investigate Furniture profitability at the state level
# within Superstore's Central region.
#
# PREVIOUS FINDING:
# The Central region generated approximately $163,797
# in Furniture sales but recorded a loss of $2,871.
#
# BUSINESS QUESTION:
# Which Central region states contribute the most
# to Furniture's overall losses?
#
# BUSINESS RELEVANCE:
# State-level analysis helps identify geographic
# areas that may require further investigation.
#
# IMPORTANT:
# Negative state-level profit indicates an overall
# loss for that state's Furniture transactions.
#
# These results do not establish why losses occurred.


# ------------------------------------------------------------
# STEP 1: FILTER CENTRAL REGION FURNITURE RECORDS
# ------------------------------------------------------------

# The subset() function selects records that satisfy
# a specified condition.
#
# furniture_data already contains only Furniture records.
#
# Region == "Central" selects Furniture transactions
# belonging to the Central region.
#
# The filtered records are stored in a new dataset.
#
# The original dataset remains unchanged.

central_furniture <- subset(
  furniture_data,
  Region == "Central"
)


# ------------------------------------------------------------
# STEP 2: CALCULATE SALES AND PROFIT BY STATE
# ------------------------------------------------------------

# Group Central region Furniture transactions by State.
#
# cbind() allows us to summarize Sales and Profit together.
#
# FUN = sum calculates total Sales and Profit
# within each state.

central_state_performance <- aggregate(
  cbind(Sales, Profit) ~ State,
  data = central_furniture,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: CALCULATE STATE PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate the percentage of sales revenue
# remaining as profit for each state.

central_state_performance$Profit.Margin <- round(
  (central_state_performance$Profit /
     central_state_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 4: SORT STATES BY TOTAL PROFIT
# ------------------------------------------------------------

# Sort states from lowest to highest total profit.
#
# This places states generating the largest
# Furniture losses at the top.
#
# The order() function sorts numerical values
# in ascending order by default.

central_state_performance <- central_state_performance[
  order(central_state_performance$Profit),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display Furniture sales, profit, and profit margin
# for each state in the Central region.
#
# I will use these results to identify which states
# contribute most to the region's overall losses.

central_state_performance

# ------------------------------------------------------------
# 4.14 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 12: TEXAS AND ILLINOIS GENERATE
# FURNITURE LOSSES IN THE CENTRAL REGION
#
# PURPOSE:
# Identify which states contribute to the
# Central region's negative Furniture profit.
#
# RESULTS:
#
# TEXAS:
# Sales: $60,593.29
# Profit: -$10,436.14
# Profit Margin: -17.22%
#
# ILLINOIS:
# Sales: $28,274.52
# Profit: -$9,076.29
# Profit Margin: -32.10%
#
# COMBINED LOSSES:
# Approximately $19,512
#
# OTHER CENTRAL REGION STATES:
# The remaining ten states generated
# positive overall Furniture profits.
#
# INTERPRETATION:
#
# Texas generated the largest total Furniture
# loss among Central region states.
#
# Illinois recorded the lowest Furniture
# profit margin at -32.10%.
#
# Texas and Illinois were the only states
# with negative overall Furniture profits
# in the Central region.
#
# Their combined losses were partially offset
# by profits from the remaining ten states.
#
# BUSINESS IMPLICATION:
#
# Texas and Illinois should be prioritized
# for additional Furniture profitability analysis.
#
# Understanding the performance of these states
# may help identify opportunities to improve
# the Central region's financial results.
#
# POTENTIAL FACTORS TO INVESTIGATE:
#
# 1. Discounting patterns in Texas and Illinois.
# 2. Furniture subcategory performance.
# 3. Product-level profitability.
# 4. Differences in sales volume and product mix.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results do not establish why
#    Texas and Illinois generated losses.
#
# 2. State-level sales volumes differ.
#
# 3. Product mix and discounting practices
#    may influence profitability.
#
# 4. Additional analysis is necessary before
#    recommending specific business changes.
#
# NEXT ANALYTICAL QUESTION:
#
# Are Furniture discounts higher in Texas
# and Illinois than in other Central states?

# ------------------------------------------------------------
# 4.15 ANALYZE FURNITURE DISCOUNTS BY STATE
# ------------------------------------------------------------

# PURPOSE:
# Compare average Furniture discounts across states
# within Superstore's Central region.
#
# BUSINESS QUESTION:
# Do Texas and Illinois have higher average discounts
# than other Central region states?
#
# PREVIOUS FINDING:
# Texas and Illinois were the only Central region
# states with negative overall Furniture profits.
#
# BUSINESS RELEVANCE:
# Comparing discount patterns across states may help
# identify potential contributors to regional losses.
#
# IMPORTANT:
# Higher average discounts do not automatically
# cause lower profitability.
#
# Product costs, product mix, and other factors
# may also influence financial performance.


# ------------------------------------------------------------
# STEP 1: CALCULATE AVERAGE DISCOUNT BY STATE
# ------------------------------------------------------------

# The aggregate() function groups Furniture
# transactions by State.
#
# Discount ~ State tells R to calculate discounts
# separately for each state.
#
# FUN = mean calculates the arithmetic average.
#
# IMPORTANT:
# Each transaction line contributes equally.
# This is not a sales-weighted average discount.

central_state_discounts <- aggregate(
  Discount ~ State,
  data = central_furniture,
  FUN = mean
)


# ------------------------------------------------------------
# STEP 2: CONVERT DISCOUNTS TO PERCENTAGES
# ------------------------------------------------------------

# Discount values are stored as decimals.
#
# Example:
# 0.20 represents a 20% discount.
#
# Multiply by 100 to convert to percentages.
#
# Round results to two decimal places.

central_state_discounts$Discount <- round(
  central_state_discounts$Discount * 100,
  2
)


# ------------------------------------------------------------
# STEP 3: COMBINE DISCOUNTS WITH STATE PERFORMANCE
# ------------------------------------------------------------

# The merge() function combines two datasets.
#
# I combined:
# 1. State-level sales, profit, and profit margins.
# 2. State-level average discounts.
#
# State is the common variable used for matching.

central_state_discount_analysis <- merge(
  central_state_performance,
  central_state_discounts,
  by = "State"
)


# ------------------------------------------------------------
# STEP 4: SORT BY AVERAGE DISCOUNT
# ------------------------------------------------------------

# Sort states from highest to lowest average discount.
#
# The negative sign creates descending order.

central_state_discount_analysis <- central_state_discount_analysis[
  order(-central_state_discount_analysis$Discount),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display the following for each Central region state:
#
# State
# Sales
# Profit
# Profit Margin
# Average Discount
#
# I will compare discount levels with profitability
# to identify potential geographic patterns.

central_state_discount_analysis

# ------------------------------------------------------------
# 4.15 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 13: TEXAS AND ILLINOIS HAVE HIGH DISCOUNTS
# AND NEGATIVE FURNITURE PROFITABILITY
#
# PURPOSE:
# Compare average Furniture discounts and profitability
# across states in the Central region.
#
# RESULTS:
#
# ILLINOIS:
# Average Discount: 46.83%
# Total Profit: -$9,076.29
# Profit Margin: -32.10%
#
# TEXAS:
# Average Discount: 42.30%
# Total Profit: -$10,436.14
# Profit Margin: -17.22%
#
# OTHER TEN CENTRAL STATES:
#
# Average Discount: 0.00% in each state
# Overall Furniture Profit: Positive in each state
#
# INTERPRETATION:
#
# Illinois and Texas were the only Central region
# states with nonzero average Furniture discounts.
#
# Both states generated negative overall
# Furniture profits.
#
# Illinois recorded the highest average discount
# and the lowest profit margin.
#
# Texas generated the largest total Furniture loss.
#
# The remaining ten states had no recorded
# Furniture discounts and generated positive profits.
#
# BUSINESS IMPLICATION:
#
# Discounting practices in Texas and Illinois
# deserve further investigation.
#
# These states may offer opportunities to
# identify potential profitability improvements.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results demonstrate an association
#    between discounts and profitability.
#
# 2. They do not establish that discounts
#    caused the financial losses.
#
# 3. Average discounts are calculated equally
#    across transaction lines.
#
# 4. Product mix, product costs, and sales
#    volumes may also influence profitability.
#
# 5. These findings apply specifically to
#    Furniture transactions in the Central region.
#
# NEXT ANALYTICAL QUESTION:
#
# Which Furniture subcategories generate the
# largest losses in Texas and Illinois?

# ------------------------------------------------------------
# 4.16 ANALYZE FURNITURE SUBCATEGORIES IN TEXAS AND ILLINOIS
# ------------------------------------------------------------

# PURPOSE:
# Identify which Furniture subcategories contribute
# to losses in Texas and Illinois.
#
# PREVIOUS FINDING:
# Texas and Illinois generated negative Furniture profits
# and had the highest average discounts in the Central region.
#
# BUSINESS QUESTION:
# Which Furniture subcategories are responsible for
# the largest losses in these two states?
#
# BUSINESS RELEVANCE:
# Understanding state-level subcategory performance
# helps identify specific areas for further investigation.
#
# IMPORTANT:
# Negative profit identifies a financial loss.
# It does not establish what caused that loss.


# ------------------------------------------------------------
# STEP 1: FILTER TEXAS AND ILLINOIS RECORDS
# ------------------------------------------------------------

# The %in% operator checks whether a value belongs
# to a specified group.
#
# Here, I selected Furniture records from Texas
# or Illinois.
#
# The filtered data is stored separately.
# The original dataset remains unchanged.

texas_illinois_furniture <- subset(
  central_furniture,
  State %in% c("Texas", "Illinois")
)


# ------------------------------------------------------------
# STEP 2: CALCULATE SALES AND PROFIT
# ------------------------------------------------------------

# Group transactions by State and Sub.Category.
#
# Calculate total Sales and Profit for each group.
#
# This allows us to compare Furniture subcategories
# separately within Texas and Illinois.

state_subcategory_performance <- aggregate(
  cbind(Sales, Profit) ~ State + Sub.Category,
  data = texas_illinois_furniture,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: CALCULATE PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate profitability relative to sales revenue.

state_subcategory_performance$Profit.Margin <- round(
  (state_subcategory_performance$Profit /
     state_subcategory_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 4: SORT RESULTS
# ------------------------------------------------------------

# Sort by State and then by total Profit.
#
# This groups results by state and places
# the largest losses first within each state.

state_subcategory_performance <- state_subcategory_performance[
  order(
    state_subcategory_performance$State,
    state_subcategory_performance$Profit
  ),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display sales, profit, and profit margin
# for each Furniture subcategory in Texas and Illinois.
#
# I will use these results to identify which
# subcategories contribute most to state-level losses.

state_subcategory_performance

# ------------------------------------------------------------
# 4.16 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 14: ALL FURNITURE SUBCATEGORIES GENERATE
# LOSSES IN TEXAS AND ILLINOIS
#
# PURPOSE:
# Identify which Furniture subcategories contribute
# to negative profitability in Texas and Illinois.
#
# RESULTS:
#
# ILLINOIS:
#
# Tables:
# Profit: -$4,309.74
# Profit Margin: -65.79%
#
# Furnishings:
# Profit: -$2,631.98
# Profit Margin: -91.45%
#
# Chairs:
# Profit: -$1,578.70
# Profit Margin: -10.84%
#
# Bookcases:
# Profit: -$555.87
# Profit Margin: -12.98%
#
# TEXAS:
#
# Furnishings:
# Profit: -$3,312.68
# Profit Margin: -87.95%
#
# Chairs:
# Profit: -$2,515.65
# Profit Margin: -9.47%
#
# Bookcases:
# Profit: -$2,391.14
# Profit Margin: -16.50%
#
# Tables:
# Profit: -$2,216.68
# Profit Margin: -14.06%
#
# INTERPRETATION:
#
# All four Furniture subcategories generated
# negative profits in both Texas and Illinois.
#
# Illinois Tables generated the largest total
# loss within Illinois.
#
# Texas Furnishings generated the largest total
# loss within Texas.
#
# Furnishings recorded particularly negative
# profit margins in both states.
#
# This contrasts with Furnishings' positive
# overall profit margin of 14.24%.
#
# BUSINESS IMPLICATION:
#
# Furniture profitability challenges in Texas
# and Illinois extend across all subcategories.
#
# This suggests that a broader review of
# discounting and product profitability
# may be warranted in both states.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results demonstrate differences
#    in profitability, not their causes.
#
# 2. State and subcategory sales volumes differ.
#
# 3. Product costs, product mix, and discounting
#    may influence the observed losses.
#
# 4. Additional analysis is necessary before
#    recommending specific business changes.
#
# NEXT ANALYTICAL QUESTION:
#
# How do discount levels differ across Furniture
# subcategories in Texas and Illinois?

# ------------------------------------------------------------
# 4.17 ANALYZE DISCOUNTS BY STATE AND SUBCATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Compare average Furniture discounts across
# subcategories in Texas and Illinois.
#
# BUSINESS QUESTION:
# Are high discounts present across all Furniture
# subcategories in these two states?
#
# PREVIOUS FINDING:
# All four Furniture subcategories generated
# negative profits in Texas and Illinois.
#
# BUSINESS RELEVANCE:
# Comparing discount patterns by state and
# subcategory helps identify specific areas
# that may warrant further investigation.
#
# IMPORTANT:
# Higher discounts may be associated with
# lower profitability, but this analysis
# does not establish causation.


# ------------------------------------------------------------
# STEP 1: CALCULATE AVERAGE DISCOUNTS
# ------------------------------------------------------------

# The aggregate() function groups transactions
# by State and Sub.Category.
#
# FUN = mean calculates the average discount
# within each state-subcategory combination.
#
# Each transaction line contributes equally
# to the average, regardless of sales value.

state_subcategory_discounts <- aggregate(
  Discount ~ State + Sub.Category,
  data = texas_illinois_furniture,
  FUN = mean
)


# ------------------------------------------------------------
# STEP 2: CONVERT DISCOUNTS TO PERCENTAGES
# ------------------------------------------------------------

# Discount values are stored as decimals.
#
# Multiplying by 100 converts them to percentages.
#
# The round() function displays two decimal places.

state_subcategory_discounts$Discount <- round(
  state_subcategory_discounts$Discount * 100,
  2
)


# ------------------------------------------------------------
# STEP 3: COMBINE DISCOUNTS WITH PROFITABILITY
# ------------------------------------------------------------

# The merge() function combines our discount
# results with the state-subcategory performance
# results calculated in Section 4.16.
#
# State and Sub.Category are the matching variables.
#
# The combined dataset contains:
# State, Sub.Category, Sales, Profit,
# Profit.Margin, and Discount.

state_subcategory_discount_analysis <- merge(
  state_subcategory_performance,
  state_subcategory_discounts,
  by = c("State", "Sub.Category")
)


# ------------------------------------------------------------
# STEP 4: SORT RESULTS
# ------------------------------------------------------------

# Sort by State and then by average Discount.
#
# The negative sign sorts discounts from
# highest to lowest within each state.

state_subcategory_discount_analysis <-
  state_subcategory_discount_analysis[
    order(
      state_subcategory_discount_analysis$State,
      -state_subcategory_discount_analysis$Discount
    ),
  ]


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display sales, profit, profit margin,
# and average discount for each Furniture
# subcategory in Texas and Illinois.
#
# I will compare discount patterns with
# profitability to identify relationships
# that may warrant further investigation.

state_subcategory_discount_analysis

# ------------------------------------------------------------
# 4.17 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 15: HIGH DISCOUNTS COINCIDE WITH LOSSES
# ACROSS FURNITURE SUBCATEGORIES IN TEXAS AND ILLINOIS
#
# PURPOSE:
# Compare average discounts and profitability across
# Furniture subcategories in Texas and Illinois.
#
# RESULTS:
#
# ILLINOIS:
#
# Furnishings:
# Average Discount: 60.00%
# Profit Margin: -91.45%
#
# Tables:
# Average Discount: 50.00%
# Profit Margin: -65.79%
#
# Bookcases:
# Average Discount: 30.00%
# Profit Margin: -12.98%
#
# Chairs:
# Average Discount: 30.00%
# Profit Margin: -10.84%
#
# TEXAS:
#
# Furnishings:
# Average Discount: 60.00%
# Profit Margin: -87.95%
#
# Bookcases:
# Average Discount: 32.00%
# Profit Margin: -16.50%
#
# Chairs:
# Average Discount: 30.00%
# Profit Margin: -9.47%
#
# Tables:
# Average Discount: 30.00%
# Profit Margin: -14.06%
#
# INTERPRETATION:
#
# All four Furniture subcategories in both
# Texas and Illinois generated negative profits.
#
# Every state-subcategory combination had an
# average discount of at least 30%.
#
# Furnishings had the highest average discount
# in both states at 60%.
#
# Illinois Tables also showed substantial
# discounting and negative profitability.
#
# BUSINESS IMPLICATION:
#
# Discounting practices across Furniture
# subcategories in Texas and Illinois
# warrant further investigation.
#
# These findings may help identify opportunities
# to improve profitability.
#
# IMPORTANT LIMITATIONS:
#
# 1. The results show associations, not causation.
#
# 2. Average discounts are calculated equally
#    across transaction lines.
#
# 3. Product costs, product mix, and sales volume
#    may influence profitability.
#
# 4. These findings apply specifically to
#    Furniture transactions in Texas and Illinois.
#
# NEXT ANALYTICAL QUESTION:
#
# What business recommendations can we develop
# from the findings across our Furniture analysis?

# ============================================================
# SECTION 5: BUSINESS RECOMMENDATIONS
# ============================================================

# PURPOSE:
# Translate our analytical findings into practical
# business recommendations.
#
# These recommendations are based on patterns
# identified in the Superstore dataset.
#
# BUSINESS OBJECTIVE:
# Identify opportunities to improve profitability
# while maintaining healthy sales performance.
#
# IMPORTANT:
# Our analysis is observational.
#
# I identified relationships between discounts
# and profitability, but I have not established
# that discounts directly caused financial losses.
#
# Recommendations should therefore focus on
# investigation, testing, and monitoring.


# ------------------------------------------------------------
# 5.1 RECOMMENDATION 1: REVIEW FURNITURE DISCOUNTING
# ------------------------------------------------------------

# BUSINESS PROBLEM:
#
# Furniture generated approximately $742,000
# in sales revenue but achieved a profit
# margin of only 2.49%.
#
# Our analysis identified a consistent relationship
# between higher discounts and lower profitability.


# SUPPORTING EVIDENCE:
#
# Furniture transactions with no discount:
# Profit Margin: 22.71%
#
# Discounts greater than 10% through 20%:
# Profit Margin: 3.15%
#
# Discounts greater than 20% through 30%:
# Profit Margin: -10.75%
#
# Discounts greater than 30%:
# Profit Margin: -45.76%
#
# Additionally:
#
# Profitable Furniture Products:
# Average Discount: 13.42%
#
# Unprofitable Furniture Products:
# Average Discount: 25.77%


# RECOMMENDATION:
#
# Superstore should review its Furniture
# discounting practices, particularly
# transactions discounted above 20%.
#
# The business should investigate whether
# current discount levels are financially
# sustainable across different products.
#
# Rather than immediately eliminating discounts,
# management could evaluate alternative discount
# strategies and test their financial impact.


# SUGGESTED BUSINESS ACTIONS:
#
# 1. Review heavily discounted Furniture products.
#
# 2. Identify products that consistently generate
#    losses at higher discount levels.
#
# 3. Evaluate product costs and profit margins
#    before changing discount policies.
#
# 4. Test alternative discount strategies
#    on selected products.
#
# 5. Monitor sales revenue, profit, and profit
#    margins after implementing changes.


# EXPECTED BUSINESS BENEFIT:
#
# A more targeted discounting strategy may help
# reduce losses and improve Furniture profitability.
#
# However, the actual financial impact would
# need to be evaluated through additional analysis
# and controlled testing.


# IMPORTANT LIMITATION:
#
# The observed relationship between discounts
# and profitability does not establish causation.
#
# Changes to discount policies could also affect
# customer demand and sales volume.
#
# These potential effects should be considered
# before implementing recommendations.

# ------------------------------------------------------------
# 5.2 RECOMMENDATION 2: IMPROVE UNDERPERFORMING PRODUCTS
# ------------------------------------------------------------

# PURPOSE:
# Recommend targeted actions to address Furniture
# subcategories and products generating financial losses.
#
# BUSINESS PROBLEM:
#
# Our analysis identified two Furniture subcategories
# with negative overall profitability:
#
# Tables:
# Total Profit: -$17,725.48
# Profit Margin: -8.56%
#
# Bookcases:
# Total Profit: -$3,472.56
# Profit Margin: -3.02%
#
# Combined Losses: Approximately $21,198
#
# These losses reduced the positive contributions
# generated by Chairs and Furnishings.


# ------------------------------------------------------------
# SUPPORTING EVIDENCE
# ------------------------------------------------------------

# Product-level analysis identified several Furniture
# products with substantial losses.
#
# Chromcraft Conference Tables:
# Total Profit: -$2,876.12
# Average Discount: 28.00%
#
# Bush Racetrack Conference Table:
# Total Profit: -$1,934.40
# Average Discount: 35.00%
#
# Balt Solid Wood Round Tables:
# Total Profit: -$1,201.06
# Average Discount: 20.00%
#
# Eight of the ten Furniture products with the
# largest losses belonged to the Tables subcategory.
#
# This suggests that certain Table products
# deserve particular attention.


# ------------------------------------------------------------
# BUSINESS RECOMMENDATION
# ------------------------------------------------------------

# Superstore should conduct targeted profitability
# reviews of underperforming Furniture products,
# particularly Tables and Bookcases.
#
# Rather than immediately discontinuing products,
# management should investigate the financial
# performance of individual items.
#
# The objective should be to identify opportunities
# to improve profitability while maintaining
# customer demand and revenue.


# ------------------------------------------------------------
# SUGGESTED BUSINESS ACTIONS
# ------------------------------------------------------------

# ACTION 1:
# Review individual products generating
# consistent financial losses.
#
# ACTION 2:
# Examine product costs, selling prices,
# and discounting practices.
#
# ACTION 3:
# Identify whether losses are concentrated
# in specific regions or customer segments.
#
# ACTION 4:
# Evaluate opportunities to improve pricing,
# sourcing, or product selection.
#
# ACTION 5:
# Consider product discontinuation only after
# reviewing profitability, customer demand,
# and broader business implications.


# ------------------------------------------------------------
# EXPECTED BUSINESS BENEFIT
# ------------------------------------------------------------

# Targeted product reviews may help Superstore
# identify opportunities to reduce losses.
#
# Improving the performance of underperforming
# products could strengthen Furniture's
# overall profitability.
#
# The financial impact of any changes would
# need to be evaluated through further analysis.


# ------------------------------------------------------------
# IMPORTANT LIMITATIONS
# ------------------------------------------------------------

# 1. Negative profit does not automatically mean
#    a product should be discontinued.
#
# 2. Products may contribute to customer retention,
#    complementary purchases, or other business goals.
#
# 3. Product costs, customer demand, and pricing
#    should be evaluated before making changes.
#
# 4. Our analysis identifies underperformance
#    but does not establish its underlying causes.

# ------------------------------------------------------------
# 5.3 RECOMMENDATION 3: IMPROVE REGIONAL PROFITABILITY
# ------------------------------------------------------------

# PURPOSE:
# Recommend targeted business actions to address
# Furniture profitability problems in specific
# geographic markets.
#
# BUSINESS PROBLEM:
#
# Our regional analysis identified the Central
# region as the only region generating an
# overall Furniture loss.
#
# Central Region:
# Sales: $163,797.20
# Profit: -$2,871.05
# Profit Margin: -1.75%
#
# Further investigation identified Texas and
# Illinois as the only Central region states
# generating overall Furniture losses.


# ------------------------------------------------------------
# SUPPORTING EVIDENCE
# ------------------------------------------------------------

# TEXAS:
#
# Furniture Sales: $60,593.29
# Furniture Profit: -$10,436.14
# Profit Margin: -17.22%
# Average Discount: 42.30%
#
# ILLINOIS:
#
# Furniture Sales: $28,274.52
# Furniture Profit: -$9,076.29
# Profit Margin: -32.10%
# Average Discount: 46.83%
#
# Combined Furniture Losses:
# Approximately $19,512
#
# The remaining ten Central region states
# generated positive Furniture profits.
#
# All four Furniture subcategories generated
# negative profits in Texas and Illinois.
#
# Average Furniture discounts in the other
# ten Central region states were 0%.


# ------------------------------------------------------------
# BUSINESS RECOMMENDATION
# ------------------------------------------------------------

# Superstore should prioritize Texas and Illinois
# for targeted Furniture profitability reviews.
#
# Management should investigate whether pricing,
# discounting practices, product mix, and costs
# contribute to the observed losses.
#
# Rather than immediately implementing broad
# pricing changes, the business should evaluate
# targeted improvements in these markets.


# ------------------------------------------------------------
# SUGGESTED BUSINESS ACTIONS
# ------------------------------------------------------------

# ACTION 1:
# Review Furniture discounting practices
# in Texas and Illinois.
#
# ACTION 2:
# Identify individual products generating
# the largest losses within each state.
#
# ACTION 3:
# Examine product costs, selling prices,
# and profitability by subcategory.
#
# ACTION 4:
# Compare product performance with profitable
# Furniture markets where appropriate.
#
# ACTION 5:
# Test targeted pricing or discount changes
# and monitor their impact on sales and profit.


# ------------------------------------------------------------
# PERFORMANCE METRICS TO MONITOR
# ------------------------------------------------------------

# 1. Total Furniture Sales
#
# 2. Total Furniture Profit
#
# 3. Furniture Profit Margin
#
# 4. Average Discount Percentage
#
# 5. Number of Unprofitable Products
#
# 6. Sales Volume by Furniture Subcategory


# ------------------------------------------------------------
# EXPECTED BUSINESS BENEFIT
# ------------------------------------------------------------

# Targeted geographic reviews may help Superstore
# identify opportunities to reduce Furniture losses.
#
# Testing improvements in selected markets could
# provide useful evidence before considering
# broader business changes.
#
# Actual financial benefits cannot be determined
# without additional analysis and evaluation.


# ------------------------------------------------------------
# IMPORTANT LIMITATIONS
# ------------------------------------------------------------

# 1. Geographic differences do not establish
#    the causes of profitability problems.
#
# 2. Higher discounts are associated with losses,
#    but causation has not been established.
#
# 3. Product costs, customer demand, and product
#    mix may influence regional profitability.
#
# 4. Pricing or discount changes could affect
#    customer purchasing behavior.
#
# 5. Recommendations should be tested and
#    evaluated before broader implementation.

# ============================================================
# SECTION 6: OVERALL GEOGRAPHIC PERFORMANCE
# ============================================================

# PURPOSE:
# Evaluate Superstore's sales and profitability
# across geographic regions.
#
# Unlike our earlier Furniture analysis, this
# section includes all three product categories:
#
# 1. Technology
# 2. Furniture
# 3. Office Supplies
#
# BUSINESS QUESTION:
# Which geographic regions generate the highest
# and lowest sales and profits?
#
# BUSINESS RELEVANCE:
# Geographic performance analysis helps identify
# regions contributing most to company revenue
# and profitability.
#
# IMPORTANT:
# Differences in regional performance do not
# automatically establish their underlying causes.


# ------------------------------------------------------------
# 6.1 CALCULATE TOTAL SALES AND PROFIT BY REGION
# ------------------------------------------------------------

# PURPOSE:
# Calculate total sales and profit for each region.
#
# The aggregate() function groups observations
# according to the Region variable.
#
# cbind() allows us to summarize multiple
# numerical variables simultaneously.
#
# FUN = sum calculates total Sales and Profit
# within each geographic region.
#
# IMPORTANT:
# I used Sample...Superstore rather than
# furniture_data because I want to analyze
# the entire business.

region_performance <- aggregate(
  cbind(Sales, Profit) ~ Region,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# CALCULATE REGIONAL PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate the percentage of sales revenue
# retained as profit within each region.

region_performance$Profit.Margin <- round(
  (region_performance$Profit /
     region_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# SORT REGIONS BY TOTAL SALES
# ------------------------------------------------------------

# Sort regions from highest to lowest sales.
#
# The negative sign (-) creates descending order.

region_performance <- region_performance[
  order(-region_performance$Sales),
]


# ------------------------------------------------------------
# DISPLAY RESULTS
# ------------------------------------------------------------

# Display Sales, Profit, and Profit Margin
# for each geographic region.
#
# These results will help us identify
# differences in overall business performance.

region_performance

# ------------------------------------------------------------
# 6.1 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 16: REGIONAL SALES AND PROFITABILITY DIFFER
# ACROSS SUPERSTORE'S GEOGRAPHIC MARKETS
#
# PURPOSE:
# Compare overall sales, profit, and profit margins
# across all four geographic regions.
#
# IMPORTANT:
# This analysis includes all product categories,
# not just Furniture.
#
# RESULTS:
#
# WEST:
# Sales: $725,457.80
# Profit: $108,418.45
# Profit Margin: 14.94%
#
# EAST:
# Sales: $678,781.20
# Profit: $91,522.78
# Profit Margin: 13.48%
#
# CENTRAL:
# Sales: $501,239.90
# Profit: $39,706.36
# Profit Margin: 7.92%
#
# SOUTH:
# Sales: $391,721.90
# Profit: $46,749.43
# Profit Margin: 11.93%
#
# INTERPRETATION:
#
# West generated the highest total sales,
# total profit, and profit margin.
#
# East ranked second in both sales and profit.
#
# Central generated more sales than South
# but produced less total profit.
#
# Central also recorded the lowest overall
# profit margin at 7.92%.
#
# South generated the lowest total sales
# but achieved a higher profit margin
# than Central.
#
# BUSINESS IMPLICATION:
#
# Regional performance varies across Superstore.
#
# West demonstrates the strongest overall
# financial performance based on these metrics.
#
# Central warrants further investigation
# because of its relatively low profit margin.
#
# Our earlier Furniture analysis identified
# profitability problems in Central, particularly
# in Texas and Illinois.
#
# However, additional analysis is necessary
# to determine how other product categories
# contribute to Central's overall performance.
#
# IMPORTANT LIMITATIONS:
#
# 1. Regional performance differences do not
#    establish their underlying causes.
#
# 2. Regions have different sales volumes.
#
# 3. Product mix, discounts, and costs may
#    influence regional profitability.
#
# 4. These results summarize the entire
#    dataset rather than individual years.
#
# NEXT ANALYTICAL QUESTION:
#
# Which states generate the highest and lowest
# overall profits across Superstore?

# ------------------------------------------------------------
# 6.2 ANALYZE OVERALL SALES AND PROFITABILITY BY STATE
# ------------------------------------------------------------

# PURPOSE:
# Evaluate total sales, profit, and profit margins
# across all states represented in the dataset.
#
# BUSINESS QUESTION:
# Which states generate the highest and lowest
# overall profits for Superstore?
#
# BUSINESS RELEVANCE:
# State-level analysis helps identify geographic
# markets contributing positively or negatively
# to overall business performance.
#
# IMPORTANT:
# This analysis includes all product categories,
# not just Furniture.
#
# State-level differences do not automatically
# establish the causes of profitability problems.


# ------------------------------------------------------------
# STEP 1: CALCULATE SALES AND PROFIT BY STATE
# ------------------------------------------------------------

# The aggregate() function groups transactions
# according to the State variable.
#
# cbind() allows us to summarize Sales and Profit
# simultaneously.
#
# FUN = sum calculates total Sales and Profit
# for each state.
#
# I used the complete Superstore dataset.

state_performance <- aggregate(
  cbind(Sales, Profit) ~ State,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 2: CALCULATE STATE PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate the percentage of revenue retained
# as profit within each state.
#
# round() displays the result to two decimal places.

state_performance$Profit.Margin <- round(
  (state_performance$Profit /
     state_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 3: SORT STATES BY TOTAL PROFIT
# ------------------------------------------------------------

# Sort states from highest to lowest total profit.
#
# The negative sign (-) creates descending order.
#
# This places the most profitable states first.

state_performance <- state_performance[
  order(-state_performance$Profit),
]


# ------------------------------------------------------------
# STEP 4: DISPLAY THE FIVE MOST PROFITABLE STATES
# ------------------------------------------------------------

# The head() function displays the first rows.
#
# Since I sorted by descending profit,
# these are the five states generating
# the highest total profits.

head(state_performance, 5)


# ------------------------------------------------------------
# STEP 5: DISPLAY THE FIVE LEAST PROFITABLE STATES
# ------------------------------------------------------------

# The tail() function displays the final rows.
#
# Since the dataset is sorted by descending profit,
# these are the five states with the lowest profits.
#
# Negative values indicate overall losses.

tail(state_performance, 5)

# ------------------------------------------------------------
# 6.2 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 17: STATE-LEVEL PROFITABILITY VARIES
# CONSIDERABLY ACROSS SUPERSTORE
#
# PURPOSE:
# Identify the states generating the highest
# and lowest total profits.
#
# IMPORTANT:
# This analysis includes all product categories.
#
# FIVE MOST PROFITABLE STATES:
#
# California:
# Total Profit: $76,381.39
# Profit Margin: 16.69%
#
# New York:
# Total Profit: $74,038.55
# Profit Margin: 23.82%
#
# Washington:
# Total Profit: $33,402.65
# Profit Margin: 24.09%
#
# Michigan:
# Total Profit: $24,463.19
# Profit Margin: 32.07%
#
# Virginia:
# Total Profit: $18,597.95
# Profit Margin: 26.33%
#
# FIVE LEAST PROFITABLE STATES:
#
# North Carolina:
# Total Profit: -$7,490.91
# Profit Margin: -13.47%
#
# Illinois:
# Total Profit: -$12,607.89
# Profit Margin: -15.73%
#
# Pennsylvania:
# Total Profit: -$15,559.96
# Profit Margin: -13.35%
#
# Ohio:
# Total Profit: -$16,971.38
# Profit Margin: -21.69%
#
# Texas:
# Total Profit: -$25,729.36
# Profit Margin: -15.12%
#
# INTERPRETATION:
#
# California generated the highest total profit.
#
# Michigan achieved the highest profit margin
# among the five most profitable states.
#
# Texas generated the largest overall loss.
#
# Ohio recorded the lowest profit margin
# among the five least profitable states.
#
# These results demonstrate that higher
# sales revenue does not necessarily
# translate into stronger profitability.
#
# BUSINESS IMPLICATION:
#
# Superstore should investigate the factors
# associated with losses in underperforming states.
#
# Texas, Ohio, Pennsylvania, Illinois, and
# North Carolina warrant additional attention.
#
# POTENTIAL FACTORS TO INVESTIGATE:
#
# 1. Product category performance.
# 2. Discounting patterns.
# 3. Product mix and pricing.
# 4. Differences in customer purchasing behavior.
#
# IMPORTANT LIMITATIONS:
#
# 1. State-level profitability differences
#    do not establish their underlying causes.
#
# 2. States have different sales volumes.
#
# 3. These results summarize the full dataset
#    rather than individual years.
#
# 4. Further analysis is necessary before
#    recommending specific changes.
#
# NEXT ANALYTICAL QUESTION:
#
# Which customer segments generate the
# highest sales and profits?

# ============================================================
# SECTION 7: CUSTOMER SEGMENT ANALYSIS
# ============================================================

# PURPOSE:
# Evaluate Superstore's financial performance
# across different customer segments.
#
# BUSINESS QUESTION:
# Which customer segments generate the highest
# sales revenue and total profit?
#
# BUSINESS RELEVANCE:
# Customer segment analysis helps businesses
# understand differences in purchasing activity
# and profitability across customer groups.
#
# IMPORTANT:
# This analysis includes all product categories.
#
# Differences between customer segments do not
# automatically establish their underlying causes.


# ------------------------------------------------------------
# 7.1 CALCULATE SALES AND PROFIT BY CUSTOMER SEGMENT
# ------------------------------------------------------------

# PURPOSE:
# Calculate total sales and profit for each
# customer segment in the dataset.
#
# The aggregate() function groups observations
# according to the Segment variable.
#
# cbind() allows us to summarize Sales and Profit
# simultaneously.
#
# FUN = sum calculates the total values
# within each customer segment.
#
# I used the complete Superstore dataset
# rather than the Furniture-only dataset.

segment_performance <- aggregate(
  cbind(Sales, Profit) ~ Segment,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# CALCULATE SEGMENT PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate the percentage of sales revenue
# retained as profit for each customer segment.
#
# This helps compare profitability across
# segments with different sales volumes.

segment_performance$Profit.Margin <- round(
  (segment_performance$Profit /
     segment_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# SORT SEGMENTS BY TOTAL SALES
# ------------------------------------------------------------

# Sort customer segments from highest
# to lowest total sales revenue.
#
# The negative sign (-) creates descending order.

segment_performance <- segment_performance[
  order(-segment_performance$Sales),
]


# ------------------------------------------------------------
# DISPLAY RESULTS
# ------------------------------------------------------------

# Display total Sales, Profit, and Profit Margin
# for each customer segment.
#
# These results will help identify which
# customer groups contribute most to
# Superstore's financial performance.

segment_performance

# ------------------------------------------------------------
# 7.1 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 18: CUSTOMER SEGMENTS DIFFER IN
# SALES CONTRIBUTION AND PROFITABILITY
#
# PURPOSE:
# Compare sales revenue, total profit, and profit
# margins across Superstore's customer segments.
#
# IMPORTANT:
# This analysis includes all product categories.
#
# RESULTS:
#
# CONSUMER:
# Total Sales: $1,161,401.30
# Total Profit: $134,119.21
# Profit Margin: 11.55%
#
# CORPORATE:
# Total Sales: $706,146.40
# Total Profit: $91,979.13
# Profit Margin: 13.03%
#
# HOME OFFICE:
# Total Sales: $429,653.10
# Total Profit: $60,298.68
# Profit Margin: 14.03%
#
# INTERPRETATION:
#
# Consumer generated the highest total sales
# and total profit among customer segments.
#
# However, Consumer recorded the lowest
# profit margin at 11.55%.
#
# Corporate ranked second in both total
# sales and total profit.
#
# Home Office generated the lowest total
# sales but achieved the highest profit
# margin at 14.03%.
#
# BUSINESS IMPLICATION:
#
# Customer segments contribute differently
# to Superstore's financial performance.
#
# Consumer is the largest contributor
# to overall revenue and profit.
#
# Home Office demonstrates the strongest
# profitability relative to sales revenue.
#
# These differences suggest opportunities
# to investigate purchasing patterns,
# product preferences, and discounting.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results do not establish why
#    customer segment profitability differs.
#
# 2. Segments have different sales volumes.
#
# 3. Product mix, discounts, and costs
#    may influence profitability.
#
# 4. These results summarize the full
#    dataset rather than individual years.
#
# NEXT ANALYTICAL QUESTION:
#
# How many unique customers and orders
# belong to each customer segment?

# ------------------------------------------------------------
# 7.2 ANALYZE CUSTOMERS AND ORDERS BY SEGMENT
# ------------------------------------------------------------

# PURPOSE:
# Calculate the number of unique customers and
# unique orders within each customer segment.
#
# BUSINESS QUESTION:
# How does purchasing activity differ across
# Consumer, Corporate, and Home Office segments?
#
# BUSINESS RELEVANCE:
# Understanding customer and order counts helps
# explain differences in total sales revenue.
#
# IMPORTANT:
# Each row represents an order line, not
# necessarily a separate customer order.
#
# A customer may place multiple orders.
# An order may contain multiple products.


# ------------------------------------------------------------
# STEP 1: COUNT UNIQUE CUSTOMERS BY SEGMENT
# ------------------------------------------------------------

# The aggregate() function groups records by Segment.
#
# Customer.ID identifies individual customers.
#
# unique() removes repeated customer identifiers.
#
# length() counts the remaining unique identifiers.
#
# I combined these functions to count distinct
# customers within each segment.

customers_by_segment <- aggregate(
  Customer.ID ~ Segment,
  data = Sample...Superstore,
  FUN = function(x) length(unique(x))
)

# Rename the result column for clarity.

names(customers_by_segment)[2] <- "Unique.Customers"


# ------------------------------------------------------------
# STEP 2: COUNT UNIQUE ORDERS BY SEGMENT
# ------------------------------------------------------------

# Order.ID identifies individual customer orders.
#
# Multiple rows may share the same Order.ID
# because an order can contain several products.
#
# Counting unique Order.ID values prevents
# us from counting the same order multiple times.

orders_by_segment <- aggregate(
  Order.ID ~ Segment,
  data = Sample...Superstore,
  FUN = function(x) length(unique(x))
)

# Rename the result column.

names(orders_by_segment)[2] <- "Unique.Orders"


# ------------------------------------------------------------
# STEP 3: COMBINE CUSTOMER AND ORDER COUNTS
# ------------------------------------------------------------

# The merge() function combines the two summaries.
#
# Segment is the common variable used to match
# customer counts with order counts.

segment_activity <- merge(
  customers_by_segment,
  orders_by_segment,
  by = "Segment"
)


# ------------------------------------------------------------
# STEP 4: CALCULATE ORDERS PER CUSTOMER
# ------------------------------------------------------------

# FORMULA:
# Orders per Customer = Unique Orders / Unique Customers
#
# This measures the average number of recorded
# orders per unique customer within each segment.
#
# IMPORTANT:
# This is an average across the full dataset.
# It is not an annual purchasing frequency.

segment_activity$Orders.Per.Customer <- round(
  segment_activity$Unique.Orders /
    segment_activity$Unique.Customers,
  2
)


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display customer counts, order counts,
# and average orders per customer.

segment_activity

# ------------------------------------------------------------
# 7.2 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 19: CUSTOMER SEGMENTS DIFFER IN SIZE,
# BUT AVERAGE ORDER COUNTS ARE RELATIVELY SIMILAR
#
# PURPOSE:
# Compare unique customers, unique orders, and
# average orders per customer across segments.
#
# RESULTS:
#
# CONSUMER:
# Unique Customers: 409
# Unique Orders: 2,586
# Orders per Customer: 6.32
#
# CORPORATE:
# Unique Customers: 236
# Unique Orders: 1,514
# Orders per Customer: 6.42
#
# HOME OFFICE:
# Unique Customers: 148
# Unique Orders: 909
# Orders per Customer: 6.14
#
# TOTAL:
# Unique Customers: 793
# Unique Orders: 5,009
#
# INTERPRETATION:
#
# Consumer has the largest customer base
# and generates the highest number of orders.
#
# Corporate has the highest average number
# of orders per customer at 6.42.
#
# Home Office has the smallest customer base
# and the lowest average orders per customer.
#
# However, the differences in average order
# counts are relatively small.
#
# BUSINESS IMPLICATION:
#
# Differences in customer base size may help
# explain differences in total segment revenue.
#
# Average order value and customer spending
# should also be investigated.
#
# IMPORTANT LIMITATIONS:
#
# 1. These averages cover the full dataset,
#    not individual years.
#
# 2. Orders per customer is a group-level
#    average, not an individual purchasing history.
#
# 3. Similar average order counts do not mean
#    individual customers behave identically.
#
# 4. Additional analysis is necessary to
#    understand differences in customer spending.
#
# NEXT ANALYTICAL QUESTION:
#
# How does Average Order Value differ
# across customer segments?

# ------------------------------------------------------------
# 7.3 CALCULATE AVERAGE ORDER VALUE BY CUSTOMER SEGMENT
# ------------------------------------------------------------

# PURPOSE:
# Calculate the average sales revenue generated per
# unique order within each customer segment.
#
# BUSINESS QUESTION:
# Which customer segment generates the highest
# average order value?
#
# BUSINESS RELEVANCE:
# Average Order Value (AOV) helps businesses
# understand differences in customer spending.
#
# A segment may generate more total revenue because
# it has more customers, more orders, or higher
# average spending per order.
#
# FORMULA:
# Average Order Value = Total Sales / Unique Orders
#
# IMPORTANT:
# This calculation uses the entire dataset.
# It is not an annual or monthly average.


# ------------------------------------------------------------
# STEP 1: COMBINE SALES AND ORDER COUNTS
# ------------------------------------------------------------

# The merge() function combines two datasets
# using a common variable.
#
# segment_performance contains:
# Segment, Sales, Profit, and Profit.Margin.
#
# segment_activity contains:
# Segment, Unique.Customers, Unique.Orders,
# and Orders.Per.Customer.
#
# I combined these datasets using Segment.

segment_aov <- merge(
  segment_performance,
  segment_activity,
  by = "Segment"
)


# ------------------------------------------------------------
# STEP 2: CALCULATE AVERAGE ORDER VALUE
# ------------------------------------------------------------

# Divide each segment's total sales revenue
# by its number of unique orders.
#
# The result represents average revenue per order.
#
# round() limits the result to two decimal places.

segment_aov$Average.Order.Value <- round(
  segment_aov$Sales / segment_aov$Unique.Orders,
  2
)


# ------------------------------------------------------------
# STEP 3: SORT BY AVERAGE ORDER VALUE
# ------------------------------------------------------------

# Sort segments from highest to lowest AOV.
#
# The negative sign creates descending order.

segment_aov <- segment_aov[
  order(-segment_aov$Average.Order.Value),
]


# ------------------------------------------------------------
# STEP 4: DISPLAY RESULTS
# ------------------------------------------------------------

# Display only the columns needed to compare
# Average Order Value across customer segments.
#
# Selecting specific columns keeps the output
# focused and easier to interpret.

segment_aov[
  ,
  c("Segment", "Sales", "Unique.Orders",
    "Average.Order.Value")
]

# ------------------------------------------------------------
# 7.3 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 20: HOME OFFICE HAS THE HIGHEST
# AVERAGE ORDER VALUE
#
# PURPOSE:
# Compare average revenue per order across
# Superstore's customer segments.
#
# RESULTS:
#
# HOME OFFICE:
# Total Sales: $429,653.10
# Unique Orders: 909
# Average Order Value: $472.67
#
# CORPORATE:
# Total Sales: $706,146.40
# Unique Orders: 1,514
# Average Order Value: $466.41
#
# CONSUMER:
# Total Sales: $1,161,401.30
# Unique Orders: 2,586
# Average Order Value: $449.11
#
# INTERPRETATION:
#
# Home Office generated the highest average
# revenue per order at $472.67.
#
# Corporate ranked second at $466.41.
#
# Consumer generated the lowest average
# order value at $449.11.
#
# Despite having the lowest AOV, Consumer
# generated the highest total sales revenue.
#
# This reflects Consumer's larger number
# of customers and orders.
#
# BUSINESS IMPLICATION:
#
# Customer segments differ in both purchasing
# activity and average spending per order.
#
# Home Office generates the highest average
# revenue per order and has the highest
# overall segment profit margin.
#
# These findings suggest opportunities to
# investigate differences in product preferences,
# purchasing behavior, and customer spending.
#
# IMPORTANT LIMITATIONS:
#
# 1. AOV is calculated across the full dataset,
#    not separately by year.
#
# 2. Average Order Value does not represent
#    the amount spent by every customer.
#
# 3. Higher AOV does not automatically mean
#    higher total profitability.
#
# 4. Product mix, discounts, and purchasing
#    behavior may influence segment differences.
#
# NEXT ANALYTICAL QUESTION:
#
# How does Superstore's sales and profitability
# change over time?

# ============================================================
# SECTION 8: SALES AND PROFIT TRENDS OVER TIME
# ============================================================

# PURPOSE:
# Analyze how Superstore's financial performance
# changes over time.
#
# BUSINESS QUESTION:
# Are sales and profits increasing or decreasing
# from year to year?
#
# BUSINESS RELEVANCE:
# Understanding historical performance helps
# identify growth patterns and profitability trends.
#
# Comparing revenue and profit over time allows
# us to evaluate whether sales growth is
# accompanied by improvements in profitability.
#
# IMPORTANT:
# Historical trends describe past performance.
# They do not guarantee future results.


# ------------------------------------------------------------
# 8.1 CALCULATE YEARLY SALES AND PROFIT
# ------------------------------------------------------------

# PURPOSE:
# Calculate total sales and profit for each year
# represented in the Superstore dataset.
#
# I previously converted Order.Date into Date
# format during Section 2: Data Preparation.
#
# I can now extract the year from each order date.


# ------------------------------------------------------------
# STEP 1: EXTRACT THE ORDER YEAR
# ------------------------------------------------------------

# The format() function extracts specific
# information from a Date variable.
#
# "%Y" represents the four-digit year.
#
# The as.integer() function converts the
# extracted year into a whole number.
#
# I created a new column called Order.Year.
#
# This preserves the original Order.Date column.

Sample...Superstore$Order.Year <- as.integer(
  format(Sample...Superstore$Order.Date, "%Y")
)


# ------------------------------------------------------------
# STEP 2: CALCULATE YEARLY SALES AND PROFIT
# ------------------------------------------------------------

# The aggregate() function groups transactions
# according to Order.Year.
#
# cbind() combines Sales and Profit so both
# variables can be summarized together.
#
# FUN = sum calculates total Sales and Profit
# for each year.

yearly_performance <- aggregate(
  cbind(Sales, Profit) ~ Order.Year,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: CALCULATE YEARLY PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Profit margin measures the percentage of
# sales revenue remaining as profit.
#
# round() limits the result to two decimal places.

yearly_performance$Profit.Margin <- round(
  (yearly_performance$Profit /
     yearly_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 4: SORT RESULTS BY YEAR
# ------------------------------------------------------------

# The order() function sorts the data.
#
# I sorted Order.Year from earliest to latest
# to make historical trends easier to examine.

yearly_performance <- yearly_performance[
  order(yearly_performance$Order.Year),
]


# ------------------------------------------------------------
# STEP 5: DISPLAY YEARLY PERFORMANCE
# ------------------------------------------------------------

# Display the following information:
#
# 1. Order.Year
# 2. Total Sales
# 3. Total Profit
# 4. Profit Margin
#
# I will use these results to investigate
# historical business performance.

yearly_performance

# ------------------------------------------------------------
# 8.1 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 21: SALES AND PROFIT INCREASED OVERALL,
# BUT PROFIT MARGINS FLUCTUATED
#
# PURPOSE:
# Evaluate yearly changes in Superstore's
# sales revenue, profit, and profit margins.
#
# RESULTS:
#
# 2014:
# Sales: $484,247.50
# Profit: $49,543.97
# Profit Margin: 10.23%
#
# 2015:
# Sales: $470,532.50
# Profit: $61,618.60
# Profit Margin: 13.10%
#
# 2016:
# Sales: $609,205.60
# Profit: $81,795.17
# Profit Margin: 13.43%
#
# 2017:
# Sales: $733,215.30
# Profit: $93,439.27
# Profit Margin: 12.74%
#
# INTERPRETATION:
#
# Sales declined slightly between 2014 and 2015,
# while total profit increased.
#
# Sales and profit both increased in 2016.
#
# Superstore achieved its highest annual
# profit margin in 2016 at 13.43%.
#
# In 2017, Superstore generated its highest
# annual sales revenue and total profit.
#
# However, the profit margin decreased
# from 13.43% in 2016 to 12.74% in 2017.
#
# BUSINESS IMPLICATION:
#
# Superstore experienced overall revenue
# and profit growth between 2014 and 2017.
#
# However, profit margins did not improve
# consistently throughout the period.
#
# This demonstrates the importance of
# monitoring both revenue growth and
# profitability.
#
# IMPORTANT LIMITATIONS:
#
# 1. These results describe historical performance.
#
# 2. Annual totals may conceal monthly
#    or seasonal variations.
#
# 3. Changes in product mix, pricing, costs,
#    and discounts may influence profitability.
#
# 4. The analysis does not establish the
#    underlying causes of annual changes.
#
# NEXT ANALYTICAL QUESTION:
#
# Are there recurring monthly or seasonal
# patterns in Superstore's sales performance?

# ------------------------------------------------------------
# 8.2 ANALYZE MONTHLY SALES AND PROFIT TRENDS
# ------------------------------------------------------------

# PURPOSE:
# Examine sales revenue and profitability
# across the twelve calendar months.
#
# BUSINESS QUESTION:
# Which months generate the highest and lowest
# sales and profits?
#
# BUSINESS RELEVANCE:
# Monthly analysis can help identify potential
# seasonal patterns in business performance.
#
# Understanding these patterns may support
# inventory planning, staffing, and forecasting.
#
# IMPORTANT:
# I will combine transactions from the same
# calendar month across all years in the dataset.
#
# For example, January includes transactions
# from January 2014, 2015, 2016, and 2017.
#
# These results describe historical monthly
# patterns and do not guarantee future trends.


# ------------------------------------------------------------
# STEP 1: EXTRACT THE ORDER MONTH
# ------------------------------------------------------------

# The format() function extracts information
# from a Date variable.
#
# "%m" represents the numerical month.
#
# January = 1
# February = 2
# ...
# December = 12
#
# as.integer() converts the extracted month
# into a whole number.
#
# Create a new column called Order.Month.

Sample...Superstore$Order.Month <- as.integer(
  format(Sample...Superstore$Order.Date, "%m")
)


# ------------------------------------------------------------
# STEP 2: CALCULATE MONTHLY SALES AND PROFIT
# ------------------------------------------------------------

# The aggregate() function groups transactions
# according to their calendar month.
#
# cbind() allows us to summarize Sales and Profit
# simultaneously.
#
# FUN = sum calculates total Sales and Profit
# across all years for each month.

monthly_performance <- aggregate(
  cbind(Sales, Profit) ~ Order.Month,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: CALCULATE MONTHLY PROFIT MARGINS
# ------------------------------------------------------------

# FORMULA:
# Profit Margin = (Total Profit / Total Sales) * 100
#
# Calculate the profit margin for each
# calendar month across the dataset.

monthly_performance$Profit.Margin <- round(
  (monthly_performance$Profit /
     monthly_performance$Sales) * 100,
  2
)


# ------------------------------------------------------------
# STEP 4: ADD MONTH NAMES
# ------------------------------------------------------------

# The month.name object contains the names
# of all twelve months in chronological order.
#
# I used Order.Month to match each numerical
# month with its corresponding name.
#
# Example:
# 1 becomes January.
# 12 becomes December.

monthly_performance$Month.Name <- month.name[
  monthly_performance$Order.Month
]


# ------------------------------------------------------------
# STEP 5: SORT MONTHS CHRONOLOGICALLY
# ------------------------------------------------------------

# Sort months from January through December.
#
# This makes seasonal patterns easier to examine.

monthly_performance <- monthly_performance[
  order(monthly_performance$Order.Month),
]


# ------------------------------------------------------------
# STEP 6: DISPLAY RESULTS
# ------------------------------------------------------------

# Display monthly sales, profit, and profit margin.
#
# These totals combine the same calendar month
# across all years represented in the dataset.

monthly_performance[
  ,
  c("Month.Name", "Sales", "Profit", "Profit.Margin")
]

# ------------------------------------------------------------
# 8.2 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 22: MONTHLY SALES AND PROFITABILITY
# VARY ACROSS THE CALENDAR YEAR
#
# PURPOSE:
# Identify differences in sales, profit, and
# profit margins across calendar months.
#
# IMPORTANT:
# Monthly totals combine the same calendar month
# across all four years (2014-2017).
#
# KEY RESULTS:
#
# HIGHEST SALES MONTH:
# November
# Total Sales: $352,461.07
# Profit: $35,468.43
# Profit Margin: 10.06%
#
# SECOND-HIGHEST SALES MONTH:
# December
# Total Sales: $325,293.50
#
# THIRD-HIGHEST SALES MONTH:
# September
# Total Sales: $307,649.95
#
# HIGHEST PROFIT MONTH:
# December
# Total Profit: $43,369.19
# Profit Margin: 13.33%
#
# HIGHEST PROFIT MARGIN:
# February
# Profit Margin: 17.23%
#
# LOWEST SALES MONTH:
# February
# Total Sales: $59,751.25
#
# LOWEST PROFIT MARGIN:
# April
# Profit Margin: 8.41%
#
# INTERPRETATION:
#
# November generated the highest combined
# sales revenue across the four years.
#
# December generated the highest total profit.
#
# February achieved the highest profit margin
# despite generating the lowest sales revenue.
#
# April recorded the lowest profit margin.
#
# BUSINESS IMPLICATION:
#
# Sales and profitability differ across
# calendar months.
#
# These patterns may be useful for investigating
# inventory planning, staffing, and sales strategies.
#
# However, recurring seasonal patterns should
# be verified using individual year-month data.
#
# IMPORTANT LIMITATIONS:
#
# 1. Monthly totals combine observations
#    across four years.
#
# 2. The results do not establish whether
#    patterns repeat consistently each year.
#
# 3. Differences in product mix, discounts,
#    and customer demand may affect performance.
#
# 4. Historical patterns do not guarantee
#    future business performance.
#
# NEXT ANALYTICAL QUESTION:
#
# Do the observed monthly sales patterns
# repeat consistently across individual years?

# ------------------------------------------------------------
# 8.3 ANALYZE MONTHLY SALES TRENDS BY YEAR
# ------------------------------------------------------------

# PURPOSE:
# Examine monthly sales performance separately
# for each year in the Superstore dataset.
#
# BUSINESS QUESTION:
# Do the same months consistently generate
# the highest sales revenue each year?
#
# BUSINESS RELEVANCE:
# Understanding recurring monthly patterns
# can help businesses improve planning.
#
# Potential applications include:
# 1. Inventory management.
# 2. Staffing decisions.
# 3. Sales forecasting.
# 4. Promotional planning.
#
# IMPORTANT:
# Our previous monthly analysis combined
# the same calendar months across four years.
#
# This analysis separates months by year
# to investigate whether patterns repeat.


# ------------------------------------------------------------
# STEP 1: CALCULATE SALES BY YEAR AND MONTH
# ------------------------------------------------------------

# The aggregate() function groups observations
# according to multiple variables.
#
# Order.Year identifies the year.
# Order.Month identifies the calendar month.
#
# Sales ~ Order.Year + Order.Month tells R
# to calculate sales for each year-month combination.
#
# FUN = sum calculates total sales within each group.

year_month_sales <- aggregate(
  Sales ~ Order.Year + Order.Month,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 2: ADD MONTH NAMES
# ------------------------------------------------------------

# The month.name object contains all twelve
# month names in chronological order.
#
# I used Order.Month to assign the correct
# month name to each observation.

year_month_sales$Month.Name <- month.name[
  year_month_sales$Order.Month
]


# ------------------------------------------------------------
# STEP 3: SORT RESULTS CHRONOLOGICALLY
# ------------------------------------------------------------

# Sort first by year and then by month.
#
# This organizes the results from
# January 2014 through December 2017.

year_month_sales <- year_month_sales[
  order(
    year_month_sales$Order.Year,
    year_month_sales$Order.Month
  ),
]


# ------------------------------------------------------------
# STEP 4: IDENTIFY THE HIGHEST SALES MONTH EACH YEAR
# ------------------------------------------------------------

# The split() function separates the dataset
# into groups based on Order.Year.
#
# lapply() applies a function to each group.
#
# which.max() identifies the position of
# the highest Sales value within each year.
#
# do.call(rbind, ...) combines the results
# into a single data frame.

highest_sales_months <- do.call(
  rbind,
  lapply(
    split(year_month_sales, year_month_sales$Order.Year),
    function(x) x[which.max(x$Sales), ]
  )
)


# ------------------------------------------------------------
# STEP 5: DISPLAY RESULTS
# ------------------------------------------------------------

# Display the highest sales month for each year.
#
# I will use these results to determine
# whether Superstore's strongest sales month
# remains consistent across years.

highest_sales_months[
  ,
  c("Order.Year", "Month.Name", "Sales")
]

# ------------------------------------------------------------
# 8.3 ANALYTICAL FINDINGS
# ------------------------------------------------------------

# FINDING 23: PEAK MONTHLY SALES OCCUR
# DURING THE LATER MONTHS OF THE YEAR
#
# PURPOSE:
# Identify the highest-revenue month within
# each year of the Superstore dataset.
#
# RESULTS:
#
# 2014:
# Highest Sales Month: September
# Total Sales: $81,777.35
#
# 2015:
# Highest Sales Month: November
# Total Sales: $75,972.56
#
# 2016:
# Highest Sales Month: December
# Total Sales: $96,999.04
#
# 2017:
# Highest Sales Month: November
# Total Sales: $118,447.82
#
# INTERPRETATION:
#
# Each year's highest-revenue month occurred
# between September and December.
#
# November was the highest-revenue month
# in both 2015 and 2017.
#
# December generated the highest monthly
# sales in 2016.
#
# September generated the highest monthly
# sales in 2014.
#
# November 2017 recorded the largest monthly
# sales total among the four annual peaks.
#
# BUSINESS IMPLICATION:
#
# Superstore's strongest sales months tend
# to occur during the later part of the year.
#
# These findings suggest that the business
# may benefit from investigating seasonal
# inventory and sales planning strategies.
#
# However, further analysis of complete
# monthly trends would provide stronger
# evidence of recurring seasonal patterns.
#
# IMPORTANT LIMITATIONS:
#
# 1. Only the highest-revenue month from
#    each year was compared.
#
# 2. The results do not establish the
#    causes of seasonal sales differences.
#
# 3. Historical patterns do not guarantee
#    future sales performance.
#
# 4. Customer demand, product mix, and
#    promotional activity may influence
#    monthly sales.
#
# NEXT PROJECT PHASE:
#
# Create visualizations that communicate
# Superstore's most important business findings.

# ============================================================
# SECTION 9: DATA VISUALIZATIONS
# ============================================================

# PURPOSE:
# Create professional visualizations that communicate
# the most important findings from our analysis.
#
# Visualizations help transform numerical results
# into information that business stakeholders
# can understand and interpret.
#
# BUSINESS RELEVANCE:
# Charts allow us to compare performance,
# identify trends, and highlight business problems.
#
# I will use ggplot2 to create visualizations
# suitable for our professional analytics portfolio.


# ------------------------------------------------------------
# 9.1 LOAD VISUALIZATION PACKAGE
# ------------------------------------------------------------

# The library() function loads an installed R package.
#
# ggplot2 provides functions for creating charts
# such as bar charts, line graphs, and scatterplots.
#
# The package must be loaded before I can use
# its visualization functions.

library(ggplot2)

# ------------------------------------------------------------
# 9.2 VISUALIZATION 1: TOTAL SALES BY PRODUCT CATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Create a bar chart comparing total sales revenue
# across Superstore's three product categories.
#
# BUSINESS QUESTION:
# Which product category generates the most revenue?
#
# BUSINESS RELEVANCE:
# This visualization helps identify the largest
# contributors to overall sales revenue.
#
# DATA SOURCE:
# sales_by_category was created in Section 4.1.
#
# The dataset contains total sales for:
# Technology, Furniture, and Office Supplies.


# ------------------------------------------------------------
# STEP 1: CREATE THE BAR CHART
# ------------------------------------------------------------

# ggplot() initializes the visualization.
#
# data = sales_by_category identifies the dataset.
#
# aes() maps variables to visual elements.
#
# x = Category places product categories
# along the horizontal axis.
#
# y = Sales places total sales revenue
# along the vertical axis.
#
# geom_col() creates bars whose heights represent
# the actual sales values.
#
# fill determines the color of the bars.

sales_category_chart <- ggplot(
  sales_by_category,
  aes(x = Category, y = Sales)
) +
  geom_col(fill = "steelblue") +
  
  # Format the vertical axis using dollar amounts.
  # This replaces scientific notation with
  # business-friendly currency labels.
# ----------------------------------------------------------
# ADD SALES VALUES ABOVE EACH BAR
# ----------------------------------------------------------

# geom_text() adds labels to the visualization.
#
# aes(label = ...) specifies the values displayed.
#
# round(Sales, 0) rounds sales to whole dollars.
#
# format() adds commas to make large numbers easier
# to read.
#
# paste0() adds a dollar sign before each value.
#
# vjust = -0.5 positions the labels above the bars.
#
# size = 4 controls the text size.

geom_text(
  aes(
    label = paste0(
      "$",
      format(
        round(Sales, 0),
        big.mark = ",",
        scientific = FALSE,
        trim = TRUE
      )
    )
  ),
  vjust = -0.5,
  size = 4
) +  
  scale_y_continuous(
    labels = function(x) paste0(
      "$", format(x, big.mark = ",", scientific = FALSE, trim = TRUE)
    )
  ) +  
  # Add a descriptive chart title and axis labels.
  
  labs(
    title = "Total Sales by Product Category",
    x = "Product Category",
    y = "Total Sales ($)"
  ) +
  
  # Apply a clean visual theme.
  
  theme_minimal()


# ------------------------------------------------------------
# STEP 2: DISPLAY THE CHART
# ------------------------------------------------------------

# Printing the chart displays it in
# RStudio's Plots panel.

print(sales_category_chart)

# ------------------------------------------------------------
# 9.3 VISUALIZATION 2: PROFIT MARGIN BY PRODUCT CATEGORY
# ------------------------------------------------------------

# PURPOSE:
# Create a bar chart comparing profit margins across
# Superstore's three product categories.
#
# BUSINESS QUESTION:
# Which product category converts the highest
# percentage of sales revenue into profit?
#
# BUSINESS RELEVANCE:
# Profit margin allows us to compare profitability
# across categories with different sales volumes.
#
# DATA SOURCE:
# category_performance was created in Section 4.3.
#
# IMPORTANT FINDING:
# Furniture has a significantly lower profit margin
# than Technology and Office Supplies.


# ------------------------------------------------------------
# STEP 1: CREATE THE PROFIT MARGIN CHART
# ------------------------------------------------------------

# ggplot() initializes the chart.
#
# aes() maps variables to visual elements.
#
# x = Category places categories on the horizontal axis.
#
# y = Profit.Margin determines the height of each bar.
#
# geom_col() creates bars using the actual margin values.
#
# I used different colors to highlight Furniture's
# relatively low profitability.

profit_margin_chart <- ggplot(
  category_performance,
  aes(x = Category, y = Profit.Margin)
) +
  
  # Create bars with different colors by category.
  
  geom_col(
    aes(fill = Category),
    width = 0.65
  ) +
  
  # Assign specific colors to each category.
  #
  # Furniture is highlighted in red to draw attention
  # to its low profit margin.
  #
  # Technology and Office Supplies use blue tones.
  
  scale_fill_manual(
    values = c(
      "Furniture" = "#C0504D",
      "Office Supplies" = "#5B9BD5",
      "Technology" = "#2F5597"
    )
  ) +
  
  # Add percentage labels above each bar.
  #
  # paste0() adds the percentage symbol.
  #
  # vjust controls the vertical position.
  #
  # size controls the text size.
  
  geom_text(
    # sprintf("%.2f", ...) displays exactly two decimal places.
    # paste0() adds the percentage symbol to each label.
    
    aes(label = paste0(sprintf("%.2f", Profit.Margin), "%")),
    vjust = -0.5,
    size = 4
  ) +
  
  # Format the vertical axis as percentages.
  
  scale_y_continuous(
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0, 0.12))
  ) +
  
  # Add a descriptive title and axis labels.
  
  labs(
    title = "Profit Margin by Product Category",
    x = "Product Category",
    y = "Profit Margin (%)"
  ) +
  
  # Apply a clean visual theme.
  
  theme_minimal() +
  
  # Remove the legend because the categories
  # are already labeled on the horizontal axis.
  
  theme(
    legend.position = "none"
  )


# ------------------------------------------------------------
# STEP 2: DISPLAY THE CHART
# ------------------------------------------------------------

# Display the completed chart in RStudio.

print(profit_margin_chart)

# ------------------------------------------------------------
# 9.4 VISUALIZATION 3: FURNITURE DISCOUNTS VS. PROFITABILITY
# ------------------------------------------------------------

# PURPOSE:
# Visualize how Furniture profit margins differ
# across discount levels.
#
# BUSINESS QUESTION:
# Are higher discount levels associated with
# lower Furniture profitability?
#
# BUSINESS RELEVANCE:
# This chart helps identify discount groups
# associated with financial losses.
#
# DATA SOURCE:
# discount_performance was created in Section 4.7.
#
# IMPORTANT:
# This visualization demonstrates an association
# between discount levels and profitability.
#
# It does not establish that discounts caused losses.


# ------------------------------------------------------------
# STEP 1: PREPARE DISCOUNT GROUPS
# ------------------------------------------------------------

# Convert Discount.Group into an ordered factor.
#
# A factor represents a categorical variable.
#
# Setting levels explicitly ensures that
# discount groups appear in the correct order.
#
# Without this step, categories may appear
# alphabetically rather than numerically.

discount_performance$Discount.Group <- factor(
  discount_performance$Discount.Group,
  levels = c(
    "0%",
    "0-10%",
    "10-20%",
    "20-30%",
    "Over 30%"
  )
)


# ------------------------------------------------------------
# STEP 2: CLASSIFY PROFITABILITY
# ------------------------------------------------------------

# The ifelse() function creates a classification
# based on whether profit margin is positive
# or negative.
#
# Positive margins are labeled "Profit".
#
# Negative margins are labeled "Loss".
#
# This classification controls the bar colors.

discount_performance$Profit.Status <- ifelse(
  discount_performance$Profit.Margin >= 0,
  "Profit",
  "Loss"
)


# ------------------------------------------------------------
# STEP 3: CREATE THE BAR CHART
# ------------------------------------------------------------

# ggplot() initializes the chart.
#
# aes() maps variables to visual elements.
#
# x = Discount.Group places discount groups
# along the horizontal axis.
#
# y = Profit.Margin determines bar height.
#
# fill = Profit.Status assigns colors
# based on whether the margin is positive
# or negative.
#
# geom_col() creates bars using actual values.

discount_profit_chart <- ggplot(
  discount_performance,
  aes(
    x = Discount.Group,
    y = Profit.Margin,
    fill = Profit.Status
  )
) +
  
  # Create bars representing profit margins.
  
  geom_col(width = 0.65) +
  
  # Assign blue to profits and red to losses.
  
  scale_fill_manual(
    values = c(
      "Profit" = "#2F5597",
      "Loss" = "#C0504D"
    )
  ) +
  
  # Add a horizontal reference line at zero.
  #
  # This separates positive and negative
  # profit margins.
  
  geom_hline(
    yintercept = 0,
    color = "black",
    linewidth = 0.5
  ) +
  
  # Add percentage labels to each bar.
  #
  # sprintf("%.2f", ...) ensures exactly
  # two decimal places.
  #
  # paste0() adds the percentage symbol.
  #
  # ifelse() positions labels differently
  # for positive and negative bars.
  
  geom_text(
    aes(
      label = paste0(
        sprintf("%.2f", Profit.Margin),
        "%"
      ),
      vjust = ifelse(
        Profit.Margin >= 0,
        -0.5,
        1.5
      )
    ),
    size = 4
  ) +
  
  # Format the vertical axis as percentages.
  #
  # expand adds space around the bars
  # so percentage labels remain visible.
  
  scale_y_continuous(
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0.15, 0.15))
  ) +
  
  # Add chart title and axis labels.
  
  labs(
    title = "Furniture Profit Margin by Discount Level",
    x = "Discount Level",
    y = "Profit Margin (%)",
    fill = "Profitability"
  ) +
  
  # Apply a clean visual theme.
  
  theme_minimal() +
  
  # Position the legend below the chart.
  
  theme(
    legend.position = "bottom"
  )


# ------------------------------------------------------------
# STEP 4: DISPLAY THE CHART
# ------------------------------------------------------------

# Display the completed visualization
# in RStudio's Plots panel.

print(discount_profit_chart)

# ------------------------------------------------------------
# 9.5 VISUALIZATION 4: REGIONAL PROFITABILITY
# ------------------------------------------------------------

# PURPOSE:
# Create a horizontal bar chart comparing profit margins
# across Superstore's four geographic regions.
#
# BUSINESS QUESTION:
# Which regions generate the highest and lowest
# profit margins?
#
# BUSINESS RELEVANCE:
# Regional profitability comparisons help identify
# geographic markets that may require further review.
#
# DATA SOURCE:
# region_performance was created in Section 6.1.
#
# IMPORTANT:
# This chart includes all product categories,
# not just Furniture.
#
# Central has the lowest overall profit margin
# among Superstore's four regions.


# ------------------------------------------------------------
# STEP 1: PREPARE REGION COLORS
# ------------------------------------------------------------

# The ifelse() function creates a classification
# based on a specified condition.
#
# Central is labeled "Needs Review".
#
# All other regions are labeled "Other Regions".
#
# This classification controls the bar colors.
#
# IMPORTANT:
# "Needs Review" is a visual label based on
# Central's relatively low profit margin.
# It does not mean the region is unprofitable.

region_performance$Region.Status <- ifelse(
  region_performance$Region == "Central",
  "Needs Review",
  "Other Regions"
)


# ------------------------------------------------------------
# STEP 2: CREATE THE HORIZONTAL BAR CHART
# ------------------------------------------------------------

# ggplot() initializes the visualization.
#
# aes() maps variables to visual elements.
#
# reorder(Region, Profit.Margin) sorts regions
# according to their profit margins.
#
# y = Profit.Margin determines the bar lengths
# after the coordinates are flipped.
#
# fill = Region.Status assigns bar colors.
#
# geom_col() creates bars using actual values.
#
# coord_flip() converts vertical bars into
# horizontal bars.

regional_profit_chart <- ggplot(
  region_performance,
  aes(
    x = reorder(Region, Profit.Margin),
    y = Profit.Margin,
    fill = Region.Status
  )
) +
  
  # Create bars representing regional profit margins.
  
  geom_col(width = 0.65) +
  
  # Assign red to Central and blue to other regions.
  
  scale_fill_manual(
    values = c(
      "Needs Review" = "#C0504D",
      "Other Regions" = "#2F5597"
    )
  ) +
  
  # Add percentage labels to each bar.
  #
  # sprintf("%.2f", ...) ensures two decimal places.
  #
  # paste0() adds the percentage symbol.
  #
  # hjust = -0.15 positions labels beyond the
  # ends of the bars before coordinates are flipped.
  
  geom_text(
    aes(
      label = paste0(
        sprintf("%.2f", Profit.Margin),
        "%"
      )
    ),
    hjust = -0.15,
    size = 4
  ) +
  
  # Format the numerical axis as percentages.
  #
  # expand adds extra space beyond the bars
  # so percentage labels remain visible.
  
  scale_y_continuous(
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0, 0.18))
  ) +
  
  # Flip the chart to display horizontal bars.
  
  coord_flip() +
  
  # Add title and axis labels.
  
  labs(
    title = "Profit Margin by Region",
    x = "Region",
    y = "Profit Margin (%)"
  ) +
  
  # Apply a clean visual theme.
  
  theme_minimal() +
  
  # Remove the legend because the bar colors
  # are used only to highlight Central.
  
  theme(
    legend.position = "none"
  )


# ------------------------------------------------------------
# STEP 3: DISPLAY THE CHART
# ------------------------------------------------------------

# Display the completed regional profitability chart
# in RStudio's Plots panel.

print(regional_profit_chart)

# ------------------------------------------------------------
# 9.6 VISUALIZATION 5: MONTHLY SALES TRENDS
# ------------------------------------------------------------

# PURPOSE:
# Create a line chart showing monthly sales revenue
# from January 2014 through December 2017.
#
# BUSINESS QUESTION:
# How did Superstore's monthly sales change over time?
#
# BUSINESS RELEVANCE:
# Monthly sales trends help businesses identify
# growth patterns, fluctuations, and possible
# seasonal changes in customer purchasing.
#
# DATA SOURCE:
# Sample...Superstore contains our cleaned dataset.
#
# IMPORTANT:
# Each month will be displayed separately by year.
#
# This differs from Section 8.2, where I combined
# the same calendar months across all four years.


# ------------------------------------------------------------
# STEP 1: CREATE A YEAR-MONTH DATE VARIABLE
# ------------------------------------------------------------

# The format() function extracts the year and month
# from the original Order.Date variable.
#
# "%Y-%m" produces values such as "2014-01".
#
# paste0() adds "-01" to represent the first day
# of each month.
#
# as.Date() converts the resulting text into
# a proper Date variable.
#
# This allows ggplot2 to display months
# chronologically along the horizontal axis.

Sample...Superstore$Year.Month <- as.Date(
  paste0(
    format(Sample...Superstore$Order.Date, "%Y-%m"),
    "-01"
  )
)


# ------------------------------------------------------------
# STEP 2: CALCULATE MONTHLY SALES
# ------------------------------------------------------------

# The aggregate() function groups transactions
# according to Year.Month.
#
# FUN = sum calculates total sales revenue
# for each individual month.
#
# Unlike our earlier monthly summary, this
# calculation keeps years separate.

monthly_sales_trend <- aggregate(
  Sales ~ Year.Month,
  data = Sample...Superstore,
  FUN = sum
)


# ------------------------------------------------------------
# STEP 3: SORT MONTHS CHRONOLOGICALLY
# ------------------------------------------------------------

# Sort the monthly results from earliest to latest.
#
# This ensures the line connects observations
# in the correct chronological order.

monthly_sales_trend <- monthly_sales_trend[
  order(monthly_sales_trend$Year.Month),
]


# ------------------------------------------------------------
# STEP 4: CREATE THE LINE CHART
# ------------------------------------------------------------

# ggplot() initializes the visualization.
#
# aes() maps variables to the chart.
#
# x = Year.Month places dates on the horizontal axis.
#
# y = Sales places monthly revenue on the vertical axis.
#
# geom_line() connects monthly observations.
#
# geom_point() adds markers for individual months.

monthly_sales_chart <- ggplot(
  monthly_sales_trend,
  aes(x = Year.Month, y = Sales)
) +
  
  # Draw the monthly sales trend line.
  
  geom_line(
    color = "#2F5597",
    linewidth = 1
  ) +
  
  # Add markers for each month.
  
  geom_point(
    color = "#2F5597",
    size = 1.8
  ) +
  
  # Format the horizontal axis.
  #
  # date_breaks = "6 months" displays labels
  # at six-month intervals.
  #
  # date_labels = "%b %Y" displays abbreviated
  # month names and four-digit years.
  
  scale_x_date(
    date_breaks = "6 months",
    date_labels = "%b %Y"
  ) +
  
  # Format the vertical axis as dollar amounts.
  #
  # This avoids scientific notation and makes
  # sales values easier for business audiences
  # to interpret.
  
  scale_y_continuous(
    labels = function(x) paste0(
      "$",
      format(
        x,
        big.mark = ",",
        scientific = FALSE,
        trim = TRUE
      )
    )
  ) +
  
  # Add a descriptive title and axis labels.
  
  labs(
    title = "Monthly Sales Trends (2014-2017)",
    x = "Order Month",
    y = "Total Monthly Sales ($)"
  ) +
  
  # Apply a clean visual theme.
  
  theme_minimal() +
  
  # Rotate date labels to prevent overlapping.
  
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )


# ------------------------------------------------------------
# STEP 5: DISPLAY THE CHART
# ------------------------------------------------------------

# Display the completed monthly sales trend
# in RStudio's Plots panel.

print(monthly_sales_chart)
