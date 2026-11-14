{% snapshot snap_order_status %}

{{
    config(
        target_schema = 'snapshots',
        unique_key = 'order_id',
        strategy = 'check',
        check_cols = ['status']
    )
}}

select  
    order_id,
    user_id,
    status,
    created_at 
    from {{source('thelook','orders')}}

{% endsnapshot %}