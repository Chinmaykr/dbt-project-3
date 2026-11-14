SELECT
    user_id,
    first_name,
    last_name,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email,
    country,
    created_at AS user_created_at,
    {{is_valid_email ('email') }} as is_valid_email
FROM {{ ref ('stg_users')}}