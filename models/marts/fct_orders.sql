{{ config(
    materialized='incremental',
    unique_key='order_item_id',
    incremental_strategy='merge'
) }}


SELECT
    order_item_id,
    order_id,
    user_id,
    product_id,
    product_name,
    category,
    department,
    sale_price,
    cost,
    retail_price,
    profit,
    status,
    order_date,
    created_at
FROM {{ ref('int_order_items_enriched') }}


{% if is_incremental() %}
where created_at > (select max(created_at) from {{this}}
)
{% endif %}