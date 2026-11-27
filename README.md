# E-Commerce App Database Management System

A relational database project developed for the **Database System Lab (CSE 210)** course at the **Department of Computer Science and Engineering, Green University of Bangladesh**.

The project models the core data operations of an e-commerce application, including users, products, inventory, carts, orders, purchases, vendors, and shipping addresses. It was implemented using **MySQL** and managed locally with **XAMPP and phpMyAdmin**.

## Project Overview

The database is organized into related tables to support common e-commerce operations and maintain data consistency through primary-key and foreign-key relationships.

### Database Structure

The database contains 14 tables:

- `bands`
- `carts`
- `categories`
- `manufacturers`
- `orderproducts`
- `orders`
- `products`
- `product_variants`
- `purchasedetails`
- `purchases`
- `shippingaddresses`
- `users`
- `user_roles`
- `vendors`

## Database Screenshots

### Database Tables in phpMyAdmin

This screenshot shows the database and its 14 tables in phpMyAdmin.

![Database tables in phpMyAdmin](assets/database-tables.png)

### Entity Relationship Diagram (ERD)

The ER diagram illustrates the tables, their fields, and the relationships between the entities.

![E-commerce database ER diagram](assets/er-diagram.png)

## Main Features

- **User management:** Store user details and associate users with roles.
- **Product management:** Maintain product information, categories, manufacturers, brands, prices, stock quantities, and product variants.
- **Shopping cart:** Store selected products, variants, and quantities for users.
- **Order management:** Organize orders, order products, payment details, discounts, and amounts.
- **Purchase management:** Record vendor purchases and purchase details.
- **Shipping information:** Store shipping addresses associated with users.
- **Data relationships:** Use primary keys and foreign keys to connect related records and support data integrity.

## SQL Concepts Practiced

The project includes SQL examples covering:

- `CREATE TABLE` and relational table design
- `INSERT`, `SELECT`, `UPDATE`, and `DELETE`
- Filtering with `WHERE`, `LIKE`, and `BETWEEN`
- Aggregate functions such as `COUNT`, `SUM`, `AVG`, and `MAX`
- `GROUP BY` and `ORDER BY`
- Subqueries
- `INNER JOIN` and `LEFT JOIN`
- A MySQL trigger to update product stock when a purchase-detail record is inserted

## Technology Stack

| Tool / Technology | Purpose |
|---|---|
| MySQL | Relational database management system |
| phpMyAdmin | Database administration and visualization |
| XAMPP | Local development environment |
| SQL | Database definition and data operations |

## How to View the Database

1. Install and open XAMPP.
2. Start **Apache** and **MySQL**.
3. Open phpMyAdmin at `http://localhost/phpmyadmin`.
4. Import the project SQL file if you have it, or create/open the database in phpMyAdmin.
5. Browse the tables and inspect their structure and relationships.

> **Note:** The screenshots in this repository document the database structure and ER diagram. The SQL dump is not included in this README package. Add your exported `.sql` file to the repository if you want others to recreate the database locally.

## Academic Information

- **Project:** E-Commerce App Database Management System
- **Course:** Database System Lab
- **Course Code:** CSE 210
- **Department:** Computer Science and Engineering
- **Institution:** Green University of Bangladesh
- **Submission Date:** 14 June 2024
- **Student:** Md Sium

## Author

**Md Sium**

- GitHub: [mdsium](https://github.com/mdsium)

---

This project was completed as an academic database lab project.
