use northwind;

select
	o.OrderID,
    o.OrderDate,
    o.ShipName,
    o.ShipAddress
from Orders o
join `order details` od
	on o.OrderID = od.OrderID
    -- join Orders to Order Details to find which products are in each order

join Products p
	on od.ProductID = p.ProductID
    -- join to Products to check the product name
    
where p.ProductName = 'Sasquatch Ale'

order by
	o.OrderDate,
    o.OrderID