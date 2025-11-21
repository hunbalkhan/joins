use northwind;

select
 p.ProductID, 	-- show id
 p.ProductName, -- show name
 p.UnitPrice, 	-- show unit price
 c.CategoryName -- show category name (from Categories)
from Products p
join Categories c
	on p.CategoryID = c.CategoryID -- joins Products to Categories using the CategoryID foreign key

order by
	c.CategoryName asc, -- sort by name
    p.ProductName asc;	-- in each category