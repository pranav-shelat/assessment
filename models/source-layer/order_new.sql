
SELECT *
FROM
{{ source('sales', 'order_new') }}