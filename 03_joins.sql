use northwind;

select
	p.ProductID,	
    p.ProductName,	
    p.UnitPrice,	
    c.CategoryName,	-- category name from Categories
    s.CompanyName as SupplierName -- supplier name from Suppliers
    
from Products p
join Categories c on p.CategoryID = c.CategoryID -- attach category info

join Suppliers s on p.SupplierID = s.SupplierID	 -- attach supplier info

order by p.ProductName asc