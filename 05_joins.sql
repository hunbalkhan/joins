use northwind;

select
	o.OrderID,
    o.ShipName,
    o.ShipAddress,
    CompanyName as ShipperName
from Orders o
join Shippers sh
	on o.ShipVia= sh.ShipperID

where o.ShipCountry = 'Germany'
order by o.OrderID;