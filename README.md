# Smart Apartment Finder & Rental Management System

## Course Information

- Course: CSC-240 Database Programming
- Semester: Fall 2026
- College: Bunker Hill Community College

## Project Overview

This project is a relational database system designed to help renters find apartments based on their needs, budget, and preferred amenities. It also helps property managers organize apartment information and monitor unit availability.

The idea for this project came from my personal experience of searching for an apartment while moving from Massachusetts to Texas.

## Project Objectives

- Store apartment and rental unit information.
- Search for available rental units.
- Compare monthly rent and additional fees.
- Find apartments within a specific budget.
- Search for units with preferred amenities.
- Monitor rental unit availability.

## Database Structure

The database is named `apartment_rental` and contains five tables.

| Table | Description |
| --- | --- |
| apartments | Stores apartment names and locations. |
| units | Stores rental prices, unit details, and availability. |
| amenities | Stores available apartment amenities. |
| unit_amenities | Connects rental units with amenities. |
| users | Stores renter and property manager information. |

## Entity Relationship Diagram (ERD)

![Entity Relationship Diagram](erd.png)

## Sample Data

The database contains fictional sample data based on College Station and Bryan, Texas.

- 5 apartment communities
- 15 rental units
- 9 amenities
- 49 unit-amenity relationships
- 5 users

## SQL Queries

The project includes eight SQL queries.

1. Find all available units.
2. Calculate total monthly cost.
3. Find affordable two-bedroom units.
4. Calculate average rent by apartment.
5. Find units with specific amenities.
6. Count units by availability status.
7. Find units with below-average rent.
8. Find units with multiple amenities.

## SQL Concepts Used

- Primary Keys and Foreign Keys
- Composite Primary Keys
- Unique Constraints
- JOIN
- WHERE and IN
- ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- Subqueries

## Project Files

| File | Description |
| --- | --- |
| project_proposal.md | Original project proposal |
| schema.sql | Database and table creation |
| sample_data.sql | Sample data insertion |
| queries.sql | SQL queries for search and analysis |
| erd.png | Entity Relationship Diagram |
| README.md | Project documentation |

## How to Run

1. Open MySQL Workbench.
2. Connect to the MySQL server.
3. Run `schema.sql` to create the database and tables.
4. Run `sample_data.sql` once on the empty tables.
5. Run `queries.sql` to test the SQL queries.

## Technologies Used

- MySQL
- MySQL Workbench
- dbdiagram.io
- GitHub
- SQL

## Conclusion

This project demonstrates how a relational database can be used to solve a real-world apartment search problem. Through this project, I learned how to design database tables, establish relationships, insert sample data, and use SQL queries to retrieve and analyze information.
