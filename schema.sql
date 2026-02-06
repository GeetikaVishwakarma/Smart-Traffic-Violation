CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    name VARCHAR(100),
    license_no VARCHAR(20) UNIQUE,
    city VARCHAR(50)
);

CREATE TABLE Vehicles (
    vehicle_id INT PRIMARY KEY,
    driver_id INT,
    vehicle_type VARCHAR(20),
    vehicle_no VARCHAR(20),
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

CREATE TABLE Violations (
    violation_id INT PRIMARY KEY,
    vehicle_id INT,
    violation_type VARCHAR(50),
    violation_date DATE,
    location VARCHAR(100),
    fine_amount INT,
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id)
);
