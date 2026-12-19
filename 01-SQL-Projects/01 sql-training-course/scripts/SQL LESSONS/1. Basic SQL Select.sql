-- This is the Simplest SELECT Statement.
Select * From customers
-- Select column names from Table.
Select fname, lname, address, city, state_id, zip from customers
-- Columns order does not matter
Select city, lname, fname, zip from customers
-- Column names with Alias
Select 
fname as 'First Name', 
lname as 'Last Name', 
address, city, 
state_id as 'State', 
zip 
from customers
-- Select into Example
Select * 
into CustomerBackup 
from customers;

Select * From CustomerBackup
-- Select DISTINCT example
Select DISTINCT state_id from customers
