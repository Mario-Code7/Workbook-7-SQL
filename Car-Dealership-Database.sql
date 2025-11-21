# ---------------------------------------------------------------------- #
# Target DBMS:           MySQL                                           #
# Project name:          Cardealership                                       #
# ---------------------------------------------------------------------- #
DROP DATABASE IF EXISTS cardealership;

CREATE DATABASE IF NOT EXISTS cardealership;

USE cardealership;

# ---------------------------------------------------------------------- #
# Tables                                                                 #
# ---------------------------------------------------------------------- #
# ---------------------------------------------------------------------- #
# Add table "Dealerships"                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE `Dealerships` (
    `Dealership_ID` INTEGER NOT NULL AUTO_INCREMENT,
    `Name` VARCHAR(50) NOT NULL,
    `Address` VARCHAR(50),
    `Phone` VARCHAR(12),
    CONSTRAINT `PK_Dealerships` PRIMARY KEY (`Dealership_ID`)
);

# ---------------------------------------------------------------------- #
# Add table "Vehicles"                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE `Vehicles` (
    `VIN` VARCHAR(17) NOT NULL,
    `Make` VARCHAR(15) NOT NULL,
    `Model` VARCHAR(15),
    `Sold` boolean default 0,
    CONSTRAINT `PK_Vehicles` PRIMARY KEY (`VIN`)
);

# ---------------------------------------------------------------------- #
# Add table "Inventory(track which dealership has a vehicle)"                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE `Inventory` (
    `Dealership_ID` INTEGER NOT NULL,
    `VIN` VARCHAR(17) NOT NULL,
    CONSTRAINT `FK_Inventory_Dealerships` 
					FOREIGN KEY (`Dealership_ID`)
					REFERENCES Dealerships(`Dealership_ID`),
	CONSTRAINT `FK_Inventory_Vehicles` 
					FOREIGN KEY (`VIN`)
					REFERENCES Vehicles(`VIN`)
);

# ---------------------------------------------------------------------- #
# Add table "Sales_contracts"                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE `Sales_contracts` (
    `ID` INTEGER AUTO_INCREMENT PRIMARY KEY,
    `VIN` VARCHAR(17) NOT NULL,
    `Sale_Date` DATE NOT NULL,
    `Customer_ID` INT NOT NULL,
    `Salesperson_ID` INT NOT NULL,
    CONSTRAINT `FK_Sales_Vehicles` 
				FOREIGN KEY (`VIN`)
                REFERENCES Vehicles(`VIN`)
);

# ---------------------------------------------------------------------- #
# Add table "Lease_contracts"                                                 #
# ---------------------------------------------------------------------- #

CREATE TABLE `Lease_contracts` (
	`ID` INTEGER AUTO_INCREMENT PRIMARY KEY,
    `VIN` VARCHAR(17) NOT NULL,
    `Lease_start` DATE NOT NULL,
    `Lease_end` DATE NOT NULL,
    `Customer_ID` INT NOT NULL,
    `Salesperson_ID` INT NOT NULL,
    CONSTRAINT `FK_Lease_Vehicles` 
				FOREIGN KEY (`VIN`)
                REFERENCES Vehicles(`VIN`)
);

# ---------------------------------------------------------------------- #
# Add info into "Dealerships"                                             #
# ---------------------------------------------------------------------- #

INSERT INTO Dealerships VALUES(null,'Prime Auto Mall', '4820 Sunset Blvd, Los Angeles, CA 90027', '213-555-9823');
INSERT INTO Dealerships VALUES(null,'Stark Motors Showroom', '200 Park Ave, Manhattan, New York, NY', '212-555-1901');
INSERT INTO Dealerships VALUES(null,'Wakanda Luxury Rides', '42 Golden City Plaza, Birnin Zana, Wakanda', '999-555-0001');
INSERT INTO Dealerships VALUES(null,'Xavier Auto & Transport', '1407 Graymalkin Lane, Salem Center, NY', '845-555-1963');
INSERT INTO Dealerships VALUES(null,'Asgardian Off-Road & Chariots', '1 Bifrost Bridge Market, New Asgard, Norway', '470-555-7777');
INSERT INTO Dealerships VALUES(null,'Nelson & Murdock Motors', '82B West 44th St, Hell’s Kitchen, New York, NY', '212-555-2209');
INSERT INTO Dealerships VALUES(null,'Guardians Galactic Imports', '18 Knowhere Outpost Dock C-12, Knowhere', '000-555-8888');
INSERT INTO Dealerships VALUES(null,'Hulk Heavy Duty Autos', '55 Banner Research Dr, Phoenix, AZ', '602-555-4022');

-- # ---------------------------------------------------------------------- #
-- # Add info into "Vehicles"                                             #
-- # ---------------------------------------------------------------------- #

INSERT INTO Vehicles VALUES('1ST4RKMT0R000001', 'Stark', 'R8 Arc Reactor', 0);
INSERT INTO Vehicles VALUES('1WKNDXLS00000002', 'Wakanda', 'Panther Cruiser', 0);
INSERT INTO Vehicles VALUES('1XMENJTP00000003', 'Xavier', 'Jet Car', 1);
INSERT INTO Vehicles VALUES('1ASG4RDCH0000004', 'Asgard', 'Bifrost Hauler', 0);
INSERT INTO Vehicles VALUES('1HKSM4SH00000005', 'Hulk', 'Gamma Truck', 1);
INSERT INTO Vehicles VALUES('1GRD1MPX00000006', 'Guardian', 'Milano Van', 0);
INSERT INTO Vehicles VALUES('1DDKVLLR00000007', 'Hellcar', 'Kitchen Runner', 0);

# ---------------------------------------------------------------------- #
# Add info into "Inventory"                                             #
# ---------------------------------------------------------------------- #

INSERT INTO Inventory VALUES(1, '1ST4RKMT0R000001'); -- Stark Motors Showroom
INSERT INTO Inventory VALUES(2, '1WKNDXLS00000002');  -- Wakanda Luxury Rides
INSERT INTO Inventory VALUES(3, '1XMENJTP00000003');  -- Xavier Auto & Transport
INSERT INTO Inventory VALUES(4, '1ASG4RDCH0000004');  -- Asgardian Off-Road & Chariots
INSERT INTO Inventory VALUES(5, '1HKSM4SH00000005');  -- Hulk Heavy Duty Autos
INSERT INTO Inventory VALUES(6, '1GRD1MPX00000006');  -- Guardians Galactic Imports
INSERT INTO Inventory VALUES(7, '1DDKVLLR00000007');  -- Nelson & Murdock Motors

# ---------------------------------------------------------------------- #
# Add info into "Sales_contracts"                                             #
# ---------------------------------------------------------------------- #

INSERT INTO Sales_contracts (VIN, Sale_Date, Customer_ID, Salesperson_ID) 
VALUES('1XMENJTP00000003', '2025-04-10', 1001, 501),   -- Jet Car sold to a student of Xavier School
('1HKSM4SH00000005', '2025-04-12', 1002, 502);  -- Gamma Truck sold to construction foreman in NYC

# ---------------------------------------------------------------------- #
# Add info into "Lease_contracts"                                             #
# ---------------------------------------------------------------------- #

INSERT INTO Lease_contracts (VIN, Lease_start, Lease_end, Customer_ID, Salesperson_ID) VALUES
('1ST4RKMT0R000001', '2025-05-01', '2026-05-01', 2001, 501),
('1WKNDXLS00000002', '2025-06-01', '2026-06-01', 2002, 502),
('1ASG4RDCH0000004', '2025-03-15', '2026-03-15', 2003, 503),
('1GRD1MPX00000006', '2025-01-10', '2026-01-10', 2004, 504),
('1DDKVLLR00000007', '2025-02-01', '2026-02-01', 2005, 505);

-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE Inventory;
-- TRUNCATE TABLE Dealerships;
-- SET FOREIGN_KEY_CHECKS = 1;

-- use cardealership;
-- select*
-- from inventory;