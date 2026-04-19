# 📊 Chicago Police Data Analysis & Predictive Modeling

An end-to-end data analysis project exploring geographic crime patterns and predictive forecasting using R.

---

## 🎯 Project Objectives
* [cite_start]**Data Engineering:** Ingest and process large-scale police datasets using `readr`[cite: 3].
* [cite_start]**Statistical Exploration:** Analyze central tendencies and geographic dispersion[cite: 44, 56].
* [cite_start]**Pattern Visualization:** Identify high-density crime types and district distributions[cite: 46, 75].
* [cite_start]**Predictive Analytics:** Build a Multiple Linear Regression model to forecast future activity[cite: 102].

---

## 🛠️ Tech Stack
* **Language:** R
* **Libraries:** `readr`, `car`, `ggplot2`
* [cite_start]**Format:** R Markdown (.Rmd) [cite: 2]

---

## 📈 Key Technical Insights

### 1. Statistical Validity (VIF Test)
To ensure the reliability of our predictions, we performed a **Variance Inflation Factor (VIF)** test. [cite_start]Our results for both **Ward** and **Year** were approximately **1.001**, proving zero multicollinearity and a technically sound model[cite: 103, 107].

### 2. Geographic Correlation
[cite_start]We identified a strong **0.68 correlation** between Wards and Police Districts[cite: 70]. [cite_start]This relationship was visualized via a linear trend line, confirming that geographic boundaries move in a predictable pattern[cite: 71, 73].

### 3. Forecasting Activity
[cite_start]We developed a custom `predict_crime` function to assist in future resource planning[cite: 105].
* [cite_start]**Case Study:** For Ward 10 in the year 2025, the model predicts a geographic center of **2.98**[cite: 106].

---

## 📁 Repository Structure
* `r project.Rmd`: The primary source code and analysis logic.
* `r-projectknit.docx`: The final knitted report.
* [cite_start]`chicago_police.csv`: Sample dataset (5,000 observations)[cite: 11].

---

## 👨‍💻 Author
**Sakthivel Rajendran**
MSc in Data Science and Business Analysis | EDC Paris Business School
*Currently seeking Data Analyst and AI Engineering internships in Paris/Lyon.*

---
