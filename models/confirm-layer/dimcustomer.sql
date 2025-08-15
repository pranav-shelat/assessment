
select
    hash(id) as CustomerKey,
	ID as CustomerId,
	FIRSTNAME,
	LASTNAME,
	CITY,
	COUNTRY,
	PHONE
FROM
    {{ source('source1', 'customer') }}