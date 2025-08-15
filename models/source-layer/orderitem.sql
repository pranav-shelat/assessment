
SELECT *
FROM
{{ source('sales', 'orderitem') }}