# 🚀 TechCrunch Funding Data Analysis & Normalization

## 📌 Project Overview
This project analyzes a TechCrunch startup funding dataset where each row represents a funding event for a company. The goal is to explore the dataset using SQL, identify key data modeling issues, and normalize the schema up to 3rd Normal Form (3NF).

---

## 🎯 Objectives
- Perform exploratory data analysis (EDA) using SQL
- Identify primary key and candidate keys
- Evaluate normalization rules (1NF, 2NF, 3NF)
- Design a normalized relational schema
- Understand separation of company vs funding event data

---

## 📂 Dataset Description

Each row represents a **single funding event**.

### Columns:
- `fund_id` → Unique identifier for funding event
- `company` → Name of the startup
- `numEmps` → Number of employees in the company
- `category` → Industry category of the company
- `city` → Company headquarters city
- `state` → Company headquarters state
- `fundedDate` → Date of funding
- `raisedAmt` → Amount raised in funding round
- `raisedCurrency` → Currency of funding
- `round` → Type of funding round (Seed, Series A, etc.)

---

## 🧠 Key Insights

### 🔑 Primary Key
- `fund_id` is the primary key as it uniquely identifies each funding event.

---

## 📊 Normalization Analysis

### ✔ 1NF (First Normal Form)
The table satisfies 1NF because:
- All columns contain atomic values
- No repeating groups or arrays exist

---

### ✔ 2NF (Second Normal Form)
The table satisfies 2NF because:
- Primary key is a single column (`fund_id`)
- No partial dependencies exist

---

### ❌ 3NF (Third Normal Form)
The table does NOT satisfy 3NF because:
- Company-level attributes (`category`, `city`, `state`, `numEmps`) depend on `company`
- This creates transitive dependency:
  `fund_id → company → company attributes`

---

## 🏗️ Proposed Normalized Schema (3NF)

### 1. Company Table
Stores company-level attributes.

```sql
CREATE TABLE company (
    company_id INT AUTO_INCREMENT PRIMARY KEY,
    company TEXT,
    numEmps INT,
    category TEXT,
    city TEXT,
    state TEXT
);
