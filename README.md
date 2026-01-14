# SQL BI Reporting & KPI Layer

## Overview
This project demonstrates how to build a SQL-based Business Intelligence reporting layer
from raw transactional data.

The focus is on:
- Data modeling (fact & dimension tables)
- Reusable KPI definitions using SQL views
- Metric validation and documentation

## Data
Source: UCI Online Retail Dataset  
Raw data was imported into SQLite and preserved without modification.

## Data Model
- fact_sales: transactional sales events
- dim_customer, dim_product, dim_country: reference dimensions

## KPI Views
- Daily KPIs (revenue, orders, AOV)
- Monthly KPIs
- Country-level KPIs

## Validation
All KPIs were validated against raw data to ensure accuracy and consistency.

## Tools
- SQLite
- DB Browser for SQLite
- SQL
