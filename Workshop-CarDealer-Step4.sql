use cardealership;

-- Step 4 --

-- Question 1
/*Get all dealerships*/
select*
from dealerships;

-- Question 2
/*Find all vehicles for a specific dealership*/
select name as Dealerships, make, model
from vehicles
join inventory
on vehicles.vin = inventory.vin
join Dealerships
on inventory.dealership_ID = Dealerships.dealership_ID;

-- Question 3
/*Find a car by VIN*/
select inventory.VIN, make, model
from inventory
join vehicles
on inventory.vin = vehicles.vin;

-- Question 4
/*Find the dealership where a certain car is located, by VIN*/
select VIN, name as Dealership, address
from dealerships
join inventory
on dealerships.Dealership_ID = inventory.Dealership_ID
where VIN = '1ST4RKMT0R000001';

-- Question 5
/*Find all Dealerships that have a certain car type (i.e. Red Ford Mustang*/
select name as Dealership, make, model
from dealerships
join inventory
on dealerships.Dealership_ID = inventory.Dealership_ID
join vehicles
on inventory.VIN = vehicles.VIN;

-- Question 6
/*Get all sales information for a specific dealer for a specific date range*/
select name as Dealership, make, model, sale_date, salesperson_ID
from dealerships
join inventory
on dealerships.Dealership_ID = inventory.Dealership_ID
join vehicles
on inventory.VIN = vehicles.VIN
join sales_contracts
on vehicles.VIN = sales_contracts.VIN
where dealerships.name = 'Asgardian Off-Road & Chariots'
and sales_contracts.sale_date between '2025-04-01' and '2025-04-25'
order by sales_contracts.sale_date;