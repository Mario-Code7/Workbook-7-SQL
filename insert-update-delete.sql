use northwind;

-- Question 1
/*Add a new supplier.*/
insert into suppliers(CompanyName, ContactName)
values('Oogie Boogie', 'Jimmy Tron');

-- Question 2
/*Add a new product provided by that supplier*/
insert into products(ProductName, SupplierID, unitprice)
values('GroovyShoes', 30, 25);

-- Question 3
/*List all products and their suppliers*/
select productname, companyname
from products
join suppliers
on products.supplierID = suppliers.supplierID;

-- Question 4
/*Raise the price of your new product by 15%.*/
update products
set unitprice = unitprice * 1.15
where productID = 79;

-- Question 5 
/*List the products and prices of all products from that supplier.*/
select productname, unitprice
from products
join suppliers
on products.supplierID = products.supplierID
where ProductName like '%groovyshoes%';

-- Question 6
/*Delete the new product.*/
delete from products
where ProductID = 79;

-- Question 7
/*Delete the new supplier.*/
delete from suppliers
where supplierID = 32;

-- Question 8
/*List all products.*/
select *
from products;

-- Question 9
/*List all suppliers.*/
select *
from suppliers;