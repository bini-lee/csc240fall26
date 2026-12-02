-- Smart Apartment Finder & Rental Management System
-- Sample Data
-- CSC-240 Database Programming

use apartment_rental;

-- 1. Apartments Sample Data

insert into apartments
    (apartment_name, address, city, state, zip_code)
VALUES
    ('Oak Creek Apartments', '100 Oak Creek Dr', 'College Station', 'TX', '77840'),
    ('University Park Apartments', '200 University Dr', 'College Station', 'TX', '77840'),
    ('Wolf Creek Apartments', '300 Wolf Creek Dr', 'College Station', 'TX', '77845'),
    ('Green Valley Apartments', '400 Green Valley Dr', 'Bryan', 'TX', '77802'),
    ('Parkside Apartments', '500 Parkside Dr', 'Bryan', 'TX', '77801');

select * from apartments;

-- 2. Units Sample Data

insert into units
    (apartment_id, unit_number, bedrooms, bathrooms,
     square_feet, monthly_rent, monthly_fees,
     available_date, status)
values
    (1, '101', 1, 1, 750, 950, 75, '2026-12-10', 'Available'),
    (1, '102', 2, 2, 1050, 1250, 100, '2026-12-15', 'Available'),
    (1, '103', 3, 2, 1350, 1550, 100, NULL, 'Occupied'),

    (2, '201', 1, 1, 800, 1050, 80, '2026-12-05', 'Available'),
    (2, '202', 2, 2, 1150, 1400, 120, '2026-12-20', 'Reserved'),
    (2, '203', 3, 2, 1450, 1700, 120, NULL, 'Occupied'),

    (3, '301', 1, 1, 700, 900, 65, '2026-12-10', 'Available'),
    (3, '302', 2, 2, 1100, 1200, 90, '2026-12-15', 'Available'),
    (3, '303', 3, 2, 1400, 1500, 90, NULL, 'Occupied'),

    (4, '401', 1, 1, 720, 850, 60, '2026-12-05', 'Available'),
    (4, '402', 2, 2, 1000, 1100, 80, '2026-12-20', 'Available'),
    (4, '403', 3, 2, 1300, 1400, 80, NULL, 'Occupied'),

    (5, '501', 1, 1, 780, 925, 70, '2026-12-10', 'Available'),
    (5, '502', 2, 2, 1080, 1150, 95, '2026-12-25', 'Reserved'),
    (5, '503', 3, 2, 1380, 1450, 95, '2027-01-01', 'Available');

select * from units;

-- 3. Amenities Sample Data

insert into amenities
    (amenity_name, description)
values
    ('In-unit Washer and Dryer', 'Washer and dryer inside the unit'),
    ('Swimming Pool', 'Community swimming pool'),
    ('Fitness Center', 'On-site fitness center'),
    ('Covered Parking', 'Covered parking for residents'),
    ('Pet Friendly', 'Pets are allowed'),
    ('High-Speed Internet', 'High-speed internet included'),
    ('Shuttle Bus', 'Shuttle bus service to campus'),
    ('Balcony', 'Private balcony or patio'),
    ('Dishwasher', 'Dishwasher inside the unit');

select * from amenities;

-- 4. Unit_Amenities Sample Data

insert into unit_amenities
    (unit_id, amenity_id)
values
    (1, 1), (1, 6), (1, 9),
    (2, 1), (2, 4), (2, 8), (2, 9),
    (3, 1), (3, 5), (3, 8), (3, 9),

    (4, 2), (4, 3), (4, 7),
    (5, 1), (5, 3), (5, 7), (5, 9),
    (6, 1), (6, 2), (6, 8), (6, 9),

    (7, 1), (7, 6), (7, 7),
    (8, 1), (8, 6), (8, 7), (8, 9),
    (9, 1), (9, 5), (9, 8), (9, 9),

    (10, 5), (10, 9),
    (11, 1), (11, 5), (11, 9),
    (12, 1), (12, 4), (12, 8),

    (13, 2), (13, 6),
    (14, 1), (14, 3), (14, 9),
    (15, 1), (15, 4), (15, 8);

select * from unit_amenities;

-- 5. Users Sample Data

insert into users
    (first_name, last_name, email, phone, role)
values
    ('Chloe', 'Seo', 'chloe@example.com', '979-555-0101', 'Renter'),
    ('Bon', 'Koo', 'bonbon@example.com', '979-555-0102', 'Renter'),
    ('Eric', 'Lee', 'eric@example.com', '979-555-0103', 'Renter'),
    ('Bini', 'Lee', 'bini@example.com', '979-555-0104', 'Property Manager'),
    ('Liz', 'Hyun', 'liz@example.com', '979-555-0105', 'Property Manager');

select * from users;