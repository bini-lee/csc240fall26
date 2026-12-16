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
- Add new apartment communities using a stored procedure.
- Simplify apartment searches using views and functions.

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
- 51 unit-amenity relationships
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

## Views

Two views were created to simplify apartment searches.

### View 1: available_apartments

This view combines apartment and unit information. It displays available rental units, locations, rental prices, additional fees, total monthly costs, and availability dates.

Example:

```sql
select *
from available_apartments
where bedrooms = 2
    and total_monthly_cost <= 1500
order by total_monthly_cost asc;
```

This query returns three available two-bedroom units with a total monthly cost of $1,500 or less.

### View 2: available_apartment_amenities

This view combines apartment, unit, and amenity information. It helps renters find available units with specific amenities.

Example:

```sql
select *
from available_apartment_amenities
where amenity_name = 'In-unit Washer and Dryer'
order by monthly_rent asc;
```

This query returns six available units with an in-unit washer and dryer.

## Stored Procedure

### add_apartment

This stored procedure allows property managers to add a new apartment community by providing its name, address, city, state, and ZIP code.

Example:

```sql
start transaction;

call add_apartment(
    'Sunset Apartments',
    '600 Sunset Dr',
    'College Station',
    'TX',
    '77840'
);

select * from apartments;

rollback;
```

The stored procedure was tested successfully. A transaction and rollback were used to keep the original sample data unchanged after testing.

## Function

### calculate_total_monthly_cost

This function calculates the total monthly cost by adding monthly rent and monthly fees.

Example:

```sql
select calculate_total_monthly_cost(1200, 90)
    as total_monthly_cost;
```

Expected result: 1290.00

The function was also tested using all 15 rental units in the database.

```sql
select a.apartment_name, u.unit_number,
       u.monthly_rent, u.monthly_fees,
       calculate_total_monthly_cost(
           u.monthly_rent, u.monthly_fees
       ) as total_monthly_cost
from apartments a
join units u
    on a.apartment_id = u.apartment_id
order by total_monthly_cost asc;
```

This query helps renters compare the total monthly costs of different rental units.

## Testing Results

| Test | Result |
| --- | --- |
| Available Apartments View | 9 available units |
| Apartment Amenities View | 27 records |
| Affordable Two-Bedroom Search | 3 units |
| Washer and Dryer Search | 6 units |
| Add Apartment Procedure | Successfully added a test apartment |
| Rollback | Original 5 apartments restored |
| Function Calculation | $1,290.00 |
| Function Applied to All Units | 15 records |

All tests were completed successfully.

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
- Views
- Stored Procedures
- User-Defined Functions
- Transactions and Rollback

## Project Files

| File | Description |
| --- | --- |
| project_proposal.md | Original project proposal |
| schema.sql | Database and table creation |
| sample_data.sql | Sample data insertion |
| queries.sql | SQL queries for search and analysis |
| views.sql | Views for apartment searches and testing |
| stored_procedures.sql | Stored procedure and testing |
| functions.sql | Function for calculating total monthly cost and testing |
| erd.png | Entity Relationship Diagram |
| README.md | Project documentation |

## How to Run

1. Open MySQL Workbench.
2. Connect to the MySQL server.
3. Run `schema.sql` to create the database and tables.
4. Run `sample_data.sql` once on the empty tables.
5. Run `queries.sql` to test the SQL queries.
6. Run `views.sql` to create and test the views.
7. Run `stored_procedures.sql` to create and test the stored procedure.
8. Run `functions.sql` to create and test the function.

## Technologies Used

- MySQL
- MySQL Workbench
- dbdiagram.io
- GitHub
- SQL

## Conclusion

This project demonstrates how a relational database can be used to solve a real-world apartment search problem. Through this project, I learned how to design database tables, establish relationships, insert sample data, and use SQL queries to retrieve and analyze information.
