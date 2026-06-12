# E-Commerce Order Analytics

## Data Analyst Internship Project - DecodeLabs

## Overview

This project focuses on preparing an e-commerce order dataset
for analytics by performing data cleaning, transformation,
and feature engineering using Power Query.

The project follows a real-world data analyst workflow:

Raw Data → Data Cleaning → Data Transformation → Analytics Ready Dataset


## Objective

The goal of this project is to transform raw transactional data
into a clean structured dataset that can be used for:

- SQL analysis
- Power BI dashboards
- Business reporting


## Dataset

The dataset contains customer order transactions.

### Raw Dataset

Records:
1200

Columns:
14


### Final Dataset

Records:
1200

Columns:
17


## Tools Used

- Microsoft Excel
- Power Query
- GitHub


## Project Workflow


### 1. Business Understanding

Defined the analytical requirements and objectives.


### 2. Data Preparation

Performed data cleaning and transformation:

- Corrected data types
- Converted date fields
- Applied currency formatting
- Trimmed inconsistent text values
- Handled missing coupon values
- Removed duplicate OrderID records


### 3. Data Transformation

Created analytical columns:

| Column | Purpose |
|---|---|
| Product_Category | Product level analysis |
| Order Year | Yearly trend analysis |
| Order Month | Monthly trend analysis |
| Discount Status | Discount usage analysis |
| Order_Value_Segment | Order value classification |


### 4. Removed Columns

Removed fields not required for analytics:

- ShippingAddress
- TrackingNumber


Reason:

These columns were operational fields and did not contribute
to business reporting.


## Dataset Grain

One row represents:

A single customer order transaction


## Primary Key

OrderID


