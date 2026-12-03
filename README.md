# Paytm Product Dissection -- SQL Capstone Project

## Project Overview

This project presents a product dissection and relational database
design for **Paytm**, a digital payments and financial services
platform. It focuses on selected payment features and translates them
into a conceptual database schema for SQL analysis.

> **Academic project note:** This is an independent, simplified database
> design based on publicly known Paytm product features. It is not
> Paytm's actual internal database schema and does not contain real
> customer or transaction data.

## Project Scope

-   Person-to-person (P2P) UPI transfers
-   Merchant QR-code payments
-   Bill payments and recharges
-   Transaction records and payment status tracking

## Objectives

-   Understand key features and user interactions of a digital payments
    platform.
-   Identify practical problems addressed by the selected features.
-   Design a relational schema for the main entities and workflows.
-   Define primary-key and foreign-key relationships.
-   Use SQL to explore business questions based on the designed
    database.

## Database Design

The conceptual design contains **seven tables**:

  -----------------------------------------------------------------------
  Table                               Purpose
  ----------------------------------- -----------------------------------
  `users`                             Stores user profile and
                                      registration details.

  `bank_accounts`                     Stores bank-account details linked
                                      to users.

  `merchants`                         Stores merchant information for
                                      QR-based payments.

  `payment_methods`                   Stores supported payment method
                                      types.

  `transactions`                      Records payment transactions and
                                      their status.

  `billers`                           Stores biller information and
                                      categories.

  `bill_payments`                     Stores details associated with
                                      bill-payment transactions.
  -----------------------------------------------------------------------

Refer to the ER diagram and SQL DDL together when checking exact column
names, keys, and cardinalities.

## Entity Relationship Diagram

![Paytm ER Diagram](er-diagram/Paytm_ER_Diagram.png)

## SQL Analysis

The project includes SQL queries intended to answer business questions
about payment activity and the designed data model.

SQL topics demonstrated may include:

-   `SELECT`, filtering, and sorting
-   Joins
-   Aggregate functions and `GROUP BY`
-   `CASE` expressions
-   Subqueries and common table expressions (CTEs)
-   Window functions, where applicable

See the `sql/` folder for the SQL script. Check the final uploaded SQL
file for the exact query list and outputs.

## Repository Structure

``` text
paytm-product-dissection-sql-project/
│
├── README.md
├── documentation/
│   └── Paytm_Capstone_Documentation.pdf
├── sql/
│   └── Paytm_SQL_Project.sql
├── er-diagram/
│   └── Paytm_ER_Diagram.png
└── screenshots/
    ├── tables_created.png
    └── query_outputs.png
```

*This is a suggested folder structure. Keep the names in this README
consistent with the files you actually upload.*

## Tools Used

-   PostgreSQL
-   pgAdmin 4
-   SQL
-   diagrams.net (draw.io) for the ER diagram
-   GitHub for version control and project presentation

## How to Explore the Project

1.  Read the project documentation in the `documentation/` folder.
2.  Review the ER diagram in the `er-diagram/` folder.
3.  Open the SQL script in the `sql/` folder.
4.  Create or use a PostgreSQL database, then run the table-creation
    statements before executing analysis queries.
5.  Review screenshots, if included, for evidence of table creation and
    query outputs.

## Limitations

-   The schema is simplified for an academic capstone and does not
    represent Paytm's production architecture.
-   No real customer, bank-account, or payment information is included.
-   Production payment systems require additional security, compliance,
    reconciliation, fraud-prevention, and scalability controls outside
    this project's scope.

## Author

**Name:** \[Your Name\]

## References

-   Paytm official website: https://paytm.com/
-   Paytm official help and product information: https://paytm.com/care

------------------------------------------------------------------------

*This repository is an academic portfolio project. Update the author
name, file paths, SQL details, and screenshots to match the final
repository contents before publishing.*
