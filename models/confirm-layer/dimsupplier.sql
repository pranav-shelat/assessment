
select
    hash(id) as SupplierKey,
    ID as SupplierId,
	COMPANYNAME,
	CONTACTNAME,
	CONTACTTITLE,
	CITY,
	COUNTRY,
	PHONE
FROM
    {{ source('source1', 'supplier') }}