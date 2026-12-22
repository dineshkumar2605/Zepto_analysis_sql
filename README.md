# Zepto_analysis_sql
Analyzed Zepto inventory data using MySQL. Performed data cleaning, exploratory analysis, pricing and discount analysis, stock availability checks, and inventory analysis to uncover actionable business insights.
# Zepto Data Analysis Using SQL

##  Project Overview
This project focuses on analyzing Zepto product inventory data using MySQL. The objective is to explore product information, clean raw data, and generate meaningful business insights related to pricing, discounts, stock availability, and inventory management.

##  Project Objectives
- Understand product distribution across categories.
- Identify missing and inconsistent data.
- Analyze product pricing and discount patterns.
- Examine stock availability.
- Evaluate category-wise inventory and estimated revenue.

##  Dataset Description
The dataset contains Zepto product inventory information, including:

- `sku_id` – Unique product identifier.
- `category` – Product category.
- `name` – Product name.
- `mrp` – Maximum Retail Price.
- `discountedSellingPrice` – Discounted selling price.
- `availableQuantity` – Available stock quantity.
- `discountPercent` – Discount percentage.
- `outOfStock` – Stock availability status.
- `weightInGms` – Product weight in grams.
- `quantity` – Product package quantity.

##  Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

##  Project Workflow

### 1. Database & Table Creation
- Created the Zepto database and table.
- Defined appropriate data types and constraints.
- Set `sku_id` as the primary key.

### 2. Data Exploration
- Checked total records.
- Previewed sample data.
- Identified NULL values.
- Explored distinct product categories.
- Analyzed in-stock and out-of-stock products.
- Identified duplicate product names across SKUs.

### 3. Data Cleaning
- Identified products with zero MRP or selling prices.
- Removed records with zero MRP.
- Converted prices from paise to rupees.
- Prepared the dataset for analysis.

### 4. Business Analysis
- Identified products with the highest discounts.
- Analyzed high-MRP out-of-stock products.
- Estimated category-wise revenue.
- Identified high-MRP products with low discounts.
- Calculated average discounts by category.
- Analyzed price per gram for products weighing at least 100 grams.
- Segmented products into Low, Medium, and Bulk weight categories.
- Calculated total inventory weight by category.

##  Key Business Questions
1. Which products offer the highest discounts?
2. Which expensive products are currently out of stock?
3. Which categories generate the highest estimated revenue?
4. Which high-priced products have relatively low discounts?
5. Which categories offer the highest average discounts?
6. Which products provide better value per gram?
7. How is inventory weight distributed across categories?

##  Key Learnings
- Practical experience with SQL data cleaning.
- Improved understanding of aggregate functions.
- Hands-on practice with GROUP BY and HAVING.
- Applied CASE statements for data segmentation.
- Strengthened skills in business-oriented data analysis.

##  Project Structure

```text
Zepto-SQL-Data-Analysis/
│
├── zepto_analysis.sql
├── README.md
└── screenshots/
    ├── data_exploration.png
    ├── data_cleaning.png
    └── business_analysis.png
```

## Author
Dinesh Kumar S

**Skills:** SQL | MySQL | Data Cleaning | Data Analysis | Business Analytics
