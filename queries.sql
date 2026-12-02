-- Smart Apartment Finder & Rental Management System
-- SQL Queries
-- CSC-240 Database Programming

use apartment_rental;

-- Query 1: Find all available units

select *
from units
where status = 'Available';

-- Query 2: Calculate total monthly cost

select unit_id, unit_number, monthly_rent,
    monthly_fees,
    monthly_rent + monthly_fees as total_monthly_cost
from units
order by total_monthly_cost asc;

-- Query 3: Find affordable two-bedroom units

select a.apartment_name, a.city,
    u.unit_number, u.bedrooms, u.bathrooms,
    u.monthly_rent, u.monthly_fees,
    u.monthly_rent + u.monthly_fees as total_monthly_cost
from apartments a
join units u
    on a.apartment_id = u.apartment_id
where u.bedrooms = 2
    and u.status = 'Available'
    and u.monthly_rent + u.monthly_fees <= 1500
order by total_monthly_cost asc;

-- Query 4: Calculate average rent by apartment

select a.apartment_name,
       round(avg(u.monthly_rent), 2) as average_rent
from apartments a
join units u
    on a.apartment_id = u.apartment_id
group by a.apartment_id, a.apartment_name
order by average_rent asc;

-- Query 5: Find units with specific amenities

select a.apartment_name, a.city,
       u.unit_number, u.bedrooms,
       u.monthly_rent, am.amenity_name
from apartments a
join units u
    on a.apartment_id = u.apartment_id
join unit_amenities ua
    on u.unit_id = ua.unit_id
join amenities am
    on ua.amenity_id = am.amenity_id
where am.amenity_name = 'In-unit Washer and Dryer'
    and u.status = 'Available'
order by u.monthly_rent asc;

-- Query 6: Count units by availability status

select status, count(*) as total_units
from units
group by status
order by total_units desc;

-- Query 7: Find units with below-average rent

select a.apartment_name, a.city,
       u.unit_number, u.bedrooms,
       u.monthly_rent
from apartments a
join units u
    on a.apartment_id = u.apartment_id
where u.monthly_rent < (
    select avg(monthly_rent)
    from units
)
    and u.status = 'Available'
order by u.monthly_rent asc;

-- Query 8: Find units with multiple amenities

select a.apartment_name, a.city,
       u.unit_number, u.bedrooms,
       u.monthly_rent,
       count(distinct am.amenity_id) as matched_amenities
from apartments a
join units u
    on a.apartment_id = u.apartment_id
join unit_amenities ua
    on u.unit_id = ua.unit_id
join amenities am
    on ua.amenity_id = am.amenity_id
where am.amenity_name in (
    'In-unit Washer and Dryer',
    'High-Speed Internet'
)
    and u.status = 'Available'
group by a.apartment_name, a.city,
         u.unit_id, u.unit_number,
         u.bedrooms, u.monthly_rent
having count(distinct am.amenity_id) = 2
order by u.monthly_rent asc;