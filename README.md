# Zepto E-Commerce Database Analysis

## 📋 Project Overview

This project contains a comprehensive SQL database schema and analysis for the **Zepto e-commerce platform**. It includes data exploration, cleaning operations, and advanced analytical queries to derive business insights from product inventory and pricing data.

The dataset focuses on product information including categories, pricing, discounts, inventory levels, and weight specifications to support data-driven decision-making.

---

## 📊 Database Schema

### Table: `zepto_v2`

| Column | Data Type | Description |
|--------|-----------|-------------|
| **Category** | VARCHAR(120) | Product category classification |
| **name** | VARCHAR(150) | Product name (NOT NULL) |
| **mrp** | NUMERIC(8, 2) | Maximum Retail Price in rupees |
| **discountPercent** | NUMERIC(5, 2) | Discount percentage offered |
| **availableQuantity** | INT | Stock quantity available |
| **discountedSellingPrice** | NUMERIC(5, 2) | Final selling price after discount |
| **weightInGms** | INT | Product weight in grams |
| **outOfStock** | BOOLEAN | Stock availability status |
| **quantity** | INT | Total quantity |

---

## 🔍 Data Exploration Queries

### 1. Row Count Analysis
```sql
SELECT COUNT(*) FROM zepto_V2;
```
Identifies the total number of products in the dataset.

### 2. Data Quality Check (NULL Values)
Detects missing or incomplete data across all critical columns.

### 3. Category Distribution
```sql
SELECT DISTINCT Category 
FROM zepto_v2
ORDER BY Category ASC;
```
Lists all product categories available in the inventory.

### 4. Stock Status Overview
```sql
SELECT outOfStock, COUNT(*) 
FROM zepto_v2
GROUP BY outOfStock;
```
Analyzes product availability status.

### 5. Duplicate Product Detection
Identifies products appearing multiple times in the dataset.

---

## 🧹 Data Cleaning Operations

### Issue 1: Zero-Priced Products
```sql
DELETE FROM zepto_v2
WHERE mrp = 0;
```
Removes invalid product entries with zero prices.

### Issue 2: Currency Conversion (Paise to Rupees)
```sql
UPDATE zepto_v2
SET mrp = mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0;
```
Converts prices from paise to rupees for standardization.

---

## 💼 Business Insights & Analysis Queries

### **Q1: Top 10 Best-Value Products by Discount Percentage**
```sql
SELECT DISTINCT * 
FROM zepto_v2
ORDER BY discountPercent DESC 
LIMIT 10;
```
**Insight:** Identifies premium discounted products to highlight promotional opportunities and attract price-sensitive customers.

---

### **Q2: High-Value Products Currently Out of Stock**
```sql
SELECT DISTINCT * 
FROM zepto_v2
WHERE outOfStock = TRUE AND mrp > 300
ORDER BY mrp DESC;
```
**Insight:** Flags premium products with supply issues. These are high-revenue opportunities that need restocking priority.

---

### **Q3: Estimated Revenue by Category**
```sql
SELECT Category, SUM(discountedSellingPrice * availableQuantity) AS total_revenu
FROM zepto_v2
GROUP BY Category
ORDER BY total_revenu DESC;
```
**Insight:** Calculates total inventory value per category to identify top-performing product segments and revenue concentration.

---

### **Q4: Premium Products with Low Discounts**
```sql
SELECT *
FROM zepto_v2
WHERE mrp > 500 AND discountpercent < 10;
```
**Insight:** Identifies premium, high-margin products with minimal discounting—ideal for profitability analysis.

---

### **Q5: Top 5 Categories with Highest Average Discount**
```sql
SELECT DISTINCT Category, AVG(disCountpercent) AS AVG_discount
FROM zepto_v2
GROUP BY Category
ORDER BY AVG_discount DESC
LIMIT 5;
```
**Insight:** Reveals which categories rely heavily on discounting, helping optimize pricing strategies.

---

### **Q6: Price-Per-Gram Analysis (Best Value Products)**
```sql
SELECT DISTINCT name, weightInGms, discountedsellingprice,
ROUND(discountedsellingprice/weightInGms, 2) AS price_per_Gram
FROM ZEPTO_V2
WHERE weightInGms >= 100 
ORDER BY price_per_Gram;
```
**Insight:** Identifies bulk and value products with the best unit pricing—crucial for bulk buyer targeting.

---

### **Q7: Product Classification by Weight**
```sql
SELECT DISTINCT name, weightInGms,
CASE 
  WHEN weightInGms < 1000 THEN 'LOW'
  WHEN weightInGms > 5000 THEN 'Medium'
  ELSE 'Bulk'
END AS weight_category
FROM zepto_v2
ORDER BY weight_category ASC;
```
**Insight:** Segments products into weight categories for targeted marketing and logistics optimization.

---

### **Q8: Total Inventory Weight per Category**
```sql
SELECT Category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto_v2
GROUP BY Category
ORDER BY total_weight DESC;
```
**Insight:** Calculates total physical inventory weight—critical for warehouse management, logistics planning, and storage costs.

---

## 📈 Key Business Insights

1. **Category Performance**: Revenue concentration analysis identifies top performers for resource allocation.
2. **Inventory Management**: Stock-out analysis on premium items reveals supply chain bottlenecks.
3. **Pricing Strategy**: Discount patterns show competitive positioning and margin opportunities.
4. **Value Perception**: Price-per-gram metrics help customers identify best deals.
5. **Logistics Planning**: Weight analytics optimize warehouse operations and shipping costs.

---

## 🚀 Future Enhancements

### 1. **Advanced Analytics**
- [ ] Implement time-series analysis to track price changes and seasonal trends
- [ ] Add customer purchase history data for demand forecasting
- [ ] Build predictive models for inventory optimization
- [ ] Develop churn prediction for at-risk products

### 2. **Data Structure Improvements**
- [ ] Add `created_at`, `updated_at` timestamps for audit trails
- [ ] Create separate `categories` lookup table with category metadata
- [ ] Add `supplier_id` and `cost_price` for margin analysis
- [ ] Include `sku_code` for better product identification
- [ ] Add `reorder_point` and `reorder_quantity` for automated inventory management

### 3. **Additional Tables**
- [ ] `orders` table: Order header information (order_id, customer_id, order_date, total_amount)
- [ ] `order_items` table: Individual items in each order with quantity and selling price
- [ ] `customers` table: Customer profiles and segmentation data
- [ ] `promotions` table: Discount campaigns and their effectiveness
- [ ] `warehouse` table: Multi-location inventory tracking

### 4. **Performance Optimization**
- [ ] Create indexes on frequently queried columns (Category, name, outOfStock)
- [ ] Partition tables by category for faster queries on large datasets
- [ ] Implement materialized views for common aggregate queries
- [ ] Archive historical data in separate tables

### 5. **Business Intelligence**
- [ ] Build dashboards for real-time inventory monitoring
- [ ] Implement automated alerts for out-of-stock premium items
- [ ] Create competitor pricing comparison module
- [ ] Develop customer segmentation analysis
- [ ] Build profitability analysis by category and product

### 6. **Data Quality & Governance**
- [ ] Implement data validation rules at insertion
- [ ] Add data reconciliation procedures
- [ ] Create audit logs for all updates and deletions
- [ ] Establish data quality metrics and SLAs
- [ ] Implement automated duplicate detection

### 7. **Advanced Queries**
- [ ] Implement rolling average calculations for trend analysis
- [ ] Add cohort analysis for product lifecycle tracking
- [ ] Build market basket analysis to identify frequently purchased together items
- [ ] Create A/B testing framework for discount strategies
- [ ] Develop customer lifetime value (CLV) calculations

### 8. **Reporting & Automation**
- [ ] Automated daily/weekly/monthly report generation
- [ ] Email alerts for critical business events
- [ ] Integration with BI tools (Power BI, Tableau)
- [ ] Mobile app for real-time inventory visibility
- [ ] API endpoints for third-party integrations

---

## 🛠️ Technical Notes

### Known Issues & Fixes Applied
1. **Currency Inconsistency**: Prices were stored in paise; converted to rupees using division by 100
2. **Invalid Entries**: Removed products with zero MRP to maintain data integrity
3. **Case Sensitivity**: Column names have inconsistent casing (e.g., `disCountpercent` vs `discountpercent`)

### Recommendations
- Standardize column naming conventions (use snake_case: `discount_percent`, `available_quantity`)
- Implement NOT NULL constraints on critical fields
- Add CHECK constraints for valid data ranges (e.g., discount between 0-100)
- Use INT or BIGINT for IDs with PRIMARY KEY constraints

---

## 📝 Usage Instructions

### Setup
1. Create the database: `CREATE DATABASE Zepto;`
2. Run the schema creation script to create `zepto_v2` table
3. Load data from your source (CSV, API, etc.)
4. Execute data cleaning queries in the specified order

### Running Queries
Execute the analysis queries in the "Data Exploration" and "Business Insights" sections to generate reports.

---

## 📞 Support & Contribution

For questions, improvements, or additional analysis needs, feel free to open an issue or submit a pull request.

---

## 📄 License

This project is part of Zepto's e-commerce analytics initiative.

---

## 👨‍💻 Author

**Dushyant Sharma**  
GitHub: [@DushyantnSharma](https://github.com/DushyantnSharma)

---

**Last Updated**: June 2026
