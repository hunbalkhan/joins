use northwind;

select
	p.ProductName,
    c.CategoryName
from Products p
join Categories c
	on p.CategoryID = c.CategoryID
    
where 
	p.UnitPrice = (
		select max(UnitPrice) from Products
        -- finds the single higest product across all products
        );
	-- filter products to those whose UnitPrice equals that max price