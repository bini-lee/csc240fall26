-- Smart Apartment Finder & Rental Management System
-- Stored Procedures
-- CSC-240 Database Programming

use apartment_rental;

-- Procedure 1: Add a new apartment listing

drop procedure if exists add_apartment;

create procedure add_apartment(
    in p_apartment_name varchar(100),
    in p_address varchar(200),
    in p_city varchar(50),
    in p_state char(2),
    in p_zip_code varchar(10)
)
insert into apartments
    (apartment_name, address, city, state, zip_code)
VALUES
    (p_apartment_name, p_address, p_city,
    p_state, p_zip_code);

-- Test 1: Add a new apartment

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

-- Verify rollback

select * from apartments;