--select * from {{ ref('int_trips_unioned') }}
with revenue_table as (
    select 
        pickup_location_id,
        date_trunc('month', pickup_datetime) as pu_month,
        service_type,
        sum(total_amount) as revenue
    from {{ ref('int_trips_unioned') }}
    group by 1, 2, 3
)

select * from revenue_table
