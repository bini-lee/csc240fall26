-- Smart Apartment Finder & Rental Management System
-- Functions
-- CSC-240 Database Programming

use apartment_rental;

-- Function 1: Calculate total monthly cost

drop function if exists calculate_total_monthly_cost;

create function calculate_total_monthly_cost(
    p_monthly_rent decimal(10, 2),
    p_monthly_fees decimal(10, 2)
)
returns decimal(11, 2)
deterministic
no sql
return p_monthly_rent + p_monthly_fees;

-- Test 1: Calculate total monthly cost

select calculate_total_monthly_cost(1200, 90)
    as total_monthly_cost;

-- Test 2: Calculate total monthly cost for all units

select a.apartment_name, u.unit_number,
       u.monthly_rent, u.monthly_fees,
       calculate_total_monthly_cost(
        u.monthly_rent, u.monthly_fees
       ) as total_monthly_cost
from apartments a
join units u
    on a.apartment_id = u.apartment_id
order by total_monthly_cost asc;