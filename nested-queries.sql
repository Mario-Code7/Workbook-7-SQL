use northwind;

-- Question 1
/*What is the product name(s) of the most expensive products? HINT: Find
the max price in a subquery and then use that value to find products whose
price equals that value.*/
select productname, unitprice
from products
where unitprice = (select max(unitprice) 
					from products);

-- Question 2
/*What is the order id, shipping name and shipping address of all orders
shipped via "Federal Shipping"? HINT: Find the shipper id of "Federal
Shipping" in a subquery and then use that value to find the orders that
used that shipper.*/
select orderid, shipname, shipaddress
from orders
where shipvia = (select shipperid
				from shippers
                where shipperid = 3);

-- Question 3
/*What are the order ids of the orders that ordered "Sasquatch Ale"? HINT:
Find the product id of "Sasquatch Ale" in a subquery and then use that
value to find the matching orders from the `order details` table. Because
the `order details` table has a space in its name, you will need to surround
it with back ticks in the FROM clause.*/
select orderid
from `order details`
where productID= (select productID
					from products
                    where productname like "%sasquatch ale%");

-- Question 4
/*What is the name of the employee that sold order 10266?*/
select employeeID, lastName, firstName
from employees
where employeeID = (select employeeID
					from orders
                    where orderID = 10266);

-- Question 5
/*What is the name of the customer that bought order 10266?*/
select contactName
from customers
where customerID in (select customerID
					from orders
                    where customerID = 'warth');