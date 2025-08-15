
SELECT
    hash (id) as productkey,
	ID as productid,
	PRODUCTNAME,
	SUPPLIERID,
	UNITPRICE,
	PACKAGE,
	ISDISCONTINUED
FROM
{{ source('source1', 'product') }}