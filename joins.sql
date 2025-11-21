use northwind;

-- Question 1
/*List the product id, product name, unit price and category name of all
products. Order by category name and within that, by product name*/
select products.ProductID, productname, unitprice, categoryName
from products
join categories
on products.CategoryID = categories.CategoryID
order by categoryName and productname;

-- Question 2
/*List the product id, product name, unit price and supplier name of all
products that cost more than $75. Order by product name.*/
select products.ProductID, productname, unitprice, CompanyName
from products
join suppliers
on products.SupplierID = suppliers.SupplierID
where unitprice >= 75
order by productName;

-- Question 3
/*List the product id, product name, unit price, category name, and supplier
name of every product. Order by product name.*/
select products.productID, productname, unitprice, categoryName, CompanyName
from products
join suppliers
on products.supplierID = suppliers.supplierID
join categories
on products.categoryID = categories.categoryID
order by productname;

-- Question 4
/*What is the product name(s) and categories of the most expensive
products? HINT: Find the max price in a subquery and then use that in
your more complex query that joins products with categories.*/
select productName, categoryName, unitprice
from products
join categories
on products.categoryID = categories.categoryID
where unitprice in (select max(unitprice)
					from products);

-- Question 5
/*List the order id, ship name, ship address, and shipping company name of
every order that shipped to Germany.*/
select orders.orderID, shipName, shipAddress, CompanyName, shipCountry
from orders
join shippers
on orders.shipVia = shippers.shipperID
where shipcountry like '%germany%';

-- Question 6
/*List the order id, order date, ship name, ship address of all orders that
ordered "Sasquatch Ale"?*/
select orders.orderID, orderDate, shipName, shipAddress, productName
from orders
join `order details`
on orders.orderID = `order details`.orderID
join products
on `order details`.productID = products.productID
where productname like '%sasquatch ale%';