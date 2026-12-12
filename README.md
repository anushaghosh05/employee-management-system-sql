# Employee Management System (EMS) - MySQL Database Design & Queries

## Overview
This repository contains the relational database schema, sample dataset, and SQL CRUD/reporting queries developed for the **Employee Management System (EMS)** full-stack project.

## Database Structure
- **`departments`**: Stores department ID (`PRIMARY KEY`), department name (`UNIQUE`), and office location.
- **`employees`**: Stores employee details (`emp_id`, `first_name`, `last_name`, `email`, `designation`, `salary`, `hire_date`) linked to `departments` via `dept_id` (`FOREIGN KEY`).

## Files Included
1. `01_schema_and_data.sql` – Database creation, normalized table definitions (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`), and initial sample records.
2. `02_crud_and_queries.sql` – Practical SQL operations including `INSERT`, `SELECT`, `UPDATE`, `DELETE`, `INNER JOIN`, `LEFT JOIN`, `WHERE`, `ORDER BY`, and `GROUP BY`.

## Integration with Java & Spring Boot
In the full-stack application, these MySQL tables map to Java `@Entity` classes (`Employee` and `Department`) using Spring Data JPA (`JpaRepository`) to perform RESTful CRUD operations.
