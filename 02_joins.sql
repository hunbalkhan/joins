use northwind;

select
	p.ProductID,
    p.ProductName,
    p.UnitPrice,
    s.CompanyName as SupplierName
from Products p
join Suppliers s
	on p.SupplierID = s.SupplierID
    -- join products tbale to suppliers table, using SupplierID

where
	p.UnitPrice > 75	-- if products greater than unit price 75
order by
	p.ProductName asc; 	-- sort by product name ascending