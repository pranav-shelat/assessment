with dimproduct as 
(
    select productkey, productid, SUPPLIERID
    from
    {{ ref('dimproduct') }}
),
totalsales as (
    select * from 
    {{ ref('total_sale') }}    
),
dimcustomer as (
    select CustomerKey,	CustomerId
    from 
    {{ ref('dimcustomer') }}
),
dimsupplier as (
    select SupplierKey, SupplierId
    from 
    {{ ref('dimsupplier') }}
)
select 
--    saleskey
    orderid,
    orderitemid,
    CustomerKey,
    productkey,
    supplierkey,
    quantity,
    unitprice,
    total
from
    totalsales t
join dimproduct p on p.productid = t.PRODUCTID
join dimsupplier s on p.SUPPLIERID = s.SupplierId
join dimcustomer c on c.customerid = t.customerid

