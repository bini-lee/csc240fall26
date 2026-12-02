-- Smart Apartment Finder & Rental Management System
-- CSC-240 Database Programming

create DATABASE if not exists apartment_rental;

USE apartment_rental;

show tables;

-- 1. Apartments TABLE

create table if not exists apartments (
    apartment_id int auto_increment primary key,
    apartment_name varchar(100) not null,
    address varchar(200) not null,
    city varchar(50) not null,
    state char(2) not null,
    zip_code varchar(10) not null
);

show tables;

-- 2. Units TABLE

create table if not exists units(
    unit_id int auto_increment primary key,
    apartment_id int not null,
    unit_number varchar(20) not null,
    bedrooms int not null,
    bathrooms decimal(3, 1) not null,
    square_feet int not null,
    monthly_rent decimal(10, 2) not null,
    monthly_fees decimal(10, 2) not null default 0,
    available_date date,
    status enum('Available', 'Occupied', 'Reserved')
        not null default 'Available',
    unique (apartment_id, unit_number),
    foreign key (apartment_id)
        references apartments(apartment_id)
);

show tables;

-- 3. Amenities TABLE

create table if not exists amenities (
    amenity_id int auto_increment primary key,
    amenity_name varchar(100) not null unique,
    description varchar(255)
);

show tables;

-- 4. Unit_Amenities Table

create table if not exists unit_amenities (
    unit_id int not null,
    amenity_id int not null,
    primary key (unit_id, amenity_id),
    foreign key (unit_id)
        references units(unit_id),
    foreign key (amenity_id)
        references amenities(amenity_id)
);

show tables;

-- 5. Users TABLE
create table if not exists users (
    user_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique,
    phone varchar(20),
    role enum('Renter', 'Property Manager')
        not null default 'Renter',
    created_at timestamp default current_timestamp
);

show tables;