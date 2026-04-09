# PlatinumRx Data Analyst Assignment

This repository contains my end-to-end submission for the PlatinumRx Data Analyst Assignment, covering SQL analysis, Python scripting, and spreadsheet-based insights.

The focus of this project is not just task completion, but deriving meaningful business insights from structured data.

---

## 📁 Repository Structure

```
platinumrx-data-analyst-assignment/
│
├── python/         # Python scripts for data processing
├── sql/            # SQL schema, queries, and analysis
├── spreadsheet/    # Excel/Google Sheets analysis
├── README.md
```

---

## 🧩 1. SQL Analysis

### 📌 Problem Scope

Designed and queried relational datasets simulating:

* Hotel booking & billing system
* Clinic performance analytics

---

## 🏨 Hotel Data Analysis

### Key Tasks Performed

* Identified last booked rooms
* Analyzed billing data across months
* Filtered high-value transactions (> ₹1000)
* Aggregated revenue by booking and user

### 🔍 Key Insights

* **Revenue Concentration**

  * High-value bills (₹1000+) are limited but contribute disproportionately to revenue
  * Example: Bills ₹1105 and ₹1240 indicate premium customer segments

* **Customer Spending Behavior**

  * Top users contribute significantly higher total spend (₹61,000 vs ₹24,999)
  * Suggests opportunity for **loyalty targeting / premium segmentation**

* **Booking Revenue Variability**

  * Booking totals vary widely (₹530 → ₹1034 → ₹600)
  * Indicates inconsistent pricing or service usage patterns

* **Sales Channel Performance**

  * Online revenue (₹85,000) > Offline (₹65,000)
  * Suggests strong digital adoption → scale online channel further

---

## 🏥 Clinic Data Analysis

### Key Tasks Performed

* Ranked clinics based on profit (city & state level)
* Handled missing/null profit values
* Compared performance across regions

### 🔍 Key Insights

* **Top Performing Clinics**

  * Care Clinic (₹16,000) leads in Bangalore
  * ABC Clinic (₹12,000) dominates in Hyderabad

* **Geographic Revenue Distribution**

  * Profit is concentrated in major cities (blr, hyd)
  * Indicates **urban-heavy revenue dependency**

* **Data Quality Issues**

  * Null profit values observed (XYZ clinic)
  * Highlights need for **data validation pipelines**

* **Ranking Logic Observations**

  * Multiple entries ranked equally → possible ties in performance
  * Requires tie-breaking logic for clearer business decisions

---

## 📊 2. Spreadsheet Analysis

### Tasks Performed

* Cleaned and transformed ticket & feedback datasets
* Created percentage-based metrics
* Structured data for analysis

### 🔍 Key Insights

* Duplicate records indicate data integrity issues
* Percentage metrics improve interpretability of categorical data
* Feedback patterns suggest recurring operational gaps

---

## 🐍 3. Python Implementation

### Scripts Included

#### 1. Time Converter

* Converts minutes into hours and minutes
* Demonstrates basic arithmetic and formatting logic

#### 2. Remove Duplicates

* Eliminates redundant entries from dataset
* Supports data cleaning workflows

---

## 🚀 Tools & Technologies

* Python (Data Processing)
* SQL (PostgreSQL)
* Excel / Google Sheets
* Git & GitHub

---

## 📌 Key Strengths of This Project

* Structured and modular approach
* Focus on both technical execution and business insights
* Real-world data problem simulation
* Attention to data quality and validation

---

## ⚠️ Limitations & Improvements

* Dataset size is limited (simulated data)
* No automated ETL pipeline implemented
* Visualization layer (Power BI/Tableau) can enhance insights
* Advanced statistical analysis can further strengthen conclusions

---

## 🎯 Conclusion

This project demonstrates the ability to:

* Work with structured datasets
* Write efficient SQL queries
* Perform data cleaning and transformation
* Extract actionable business insights



