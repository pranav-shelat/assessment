
with total_amount as 
(select 
    sum(om.quantity*om.unitprice) as total,
    orderid, productid, om.id as orderitemid,o.customerid
from 
    {{ ref('orderitem') }} om 
join {{ ref('order_new') }} o on om.orderid = o.id
group by orderid, productid, om.id, o.customerid
)
select 
     t.total,
    t.ORDERID,
    t.productid,
    t.customerid,
    t.orderitemid,
    om.QUANTITY,
    om.UNITPRICE
from
    total_amount t
join {{ ref('orderitem') }}  om on om.id= t.orderitemid
