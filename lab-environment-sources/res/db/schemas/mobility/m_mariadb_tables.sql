-- Veloce Mobility 2026 Relational Schema (DDL Only)
-- Target database: mobility (jdbc:mariadb://mariadb:3306/mobility)

CREATE TABLE dim_date (
    date_id INT NOT NULL PRIMARY KEY,
    full_date DATE NOT NULL,
    month_num INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    quarter VARCHAR(10) NOT NULL,
    is_weekend TINYINT(1) NOT NULL
);

CREATE TABLE dim_rider (
    rider_id VARCHAR(20) NOT NULL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    rider_segment VARCHAR(50) NOT NULL,
    home_city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE dim_plan (
    plan_id VARCHAR(20) NOT NULL PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    billing_cycle VARCHAR(30) NOT NULL,
    monthly_fee DECIMAL(10, 2) NOT NULL
);

CREATE TABLE dim_station (
    station_id VARCHAR(20) NOT NULL PRIMARY KEY,
    station_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    district VARCHAR(50) NOT NULL,
    dock_capacity INT NOT NULL,
    active_bikes INT NOT NULL
);

CREATE TABLE invoices (
    invoice_id VARCHAR(20) NOT NULL PRIMARY KEY,
    rider_id VARCHAR(30) NOT NULL,
    plan_id VARCHAR(30) NOT NULL,
    station_id VARCHAR(30) NOT NULL,
    date_id INT NOT NULL,
    invoice_amount DECIMAL(10, 2) NOT NULL,
    tax_amount DECIMAL(10, 2) NOT NULL,
    payment_status VARCHAR(30) NOT NULL
);
