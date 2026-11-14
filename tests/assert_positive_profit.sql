SELECT
    order_item_id,
    sale_price,
    cost,
    profit
FROM {{ ref('fct_orders') }}
WHERE profit<0