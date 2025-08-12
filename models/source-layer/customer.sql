{{
    config(
        schema='stage_layer'
    )
}}
SELECT *
FROM
{{ source('sales', 'customer') }}