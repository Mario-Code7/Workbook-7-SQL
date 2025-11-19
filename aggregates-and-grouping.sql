use northwind;

-- Question 1
/*How many suppliers are there? Use a query!*/
select count(*)
from suppliers;

-- Question 2
/*What is the sum of all the employee's salaries?*/
select sum(Salary)
from employees;

-- Question 3
/*What is the price of the cheapest item that Northwind sells?*/
select min(unitprice)
from products;

-- Question 4
/*What is the average price of items that Northwind sells?*/
select avg(unitprice)
from products;

-- Question 5
/*What is the price of the most expensive item that Northwind sells?*/
select max(UnitPrice)
from products;

-- Question 6
/*What is the supplier ID of each supplier and the number of items they
supply? You can answer this query by only looking at the Products table.*/
select supplierid, count(*)
from products
group by SupplierID;

-- Question 7
/*What is the category ID of each category and the average price of each item
in the category? You can answer this query by only looking at the Products
table.*/
select categoryID, avg(unitprice)
from products
group by CategoryID;

-- Question 8
/*For suppliers that provide at least 5 items to Northwind, what is the
supplier ID of each supplier and the number of items they supply? You
can answer this query by only looking at the Products table.*/
select supplierId, count(ProductID)
from northwind.products
group by SupplierID
having count(ProductID) >= 5;

-- Question 9
/*List the product id, product name, and inventory value (calculated by
multiplying unit price by the number of units on hand). Sort the results in
descending order by value. If two or more have the same value, order by
product name.*/
select productID, productname, (Unitprice * UnitsInStock) as inventoryValue
from products
order by inventoryValue desc, ProductName asc;

/**/