-- Smart Apartment Finder & Rental Management System
-- Views
-- CSC-240 Database Programming

use apartment_rental;

-- View 1: Available Apartments

create or replace view available_apartments as
select a.apartment_name, a.address,
       a.city, a.state, a.zip_code,
       u.unit_number, u.bedrooms, u.bathrooms,
       u.square_feet, u.monthly_rent, u.monthly_fees,
       u.monthly_rent + u.monthly_fees as total_monthly_cost,
       u.available_date
from apartments a
join units u
    on a.apartment_id = u.apartment_id
where u.status = 'Available';

select * from available_apartments;

-- View 2: Available Apartment Amenities

create or replace view available_apartment_amenities as
select a.apartment_name, a.city,
       u.unit_id, u.unit_number, u.bedrooms,
       u.monthly_rent, am.amenity_name
from apartments a
join units u
    on a.apartment_id = u.apartment_id
join unit_amenities ua
    on u.unit_id = ua.unit_id
join amenities am
    on ua.amenity_id = am.amenity_id
where u.status = 'Available';

select * from available_apartment_amenities;

-- Test 1: Find affordable two-bedroom apartments

select *
from available_apartments
where bedrooms = 2
    and total_monthly_cost <= 1500
order by total_monthly_cost asc;

-- Test 2: Find apartments with specific amenities

select *
from available_apartment_amenities
where amenity_name = 'In-unit Washer and Dryer'
order by monthly_rent asc;