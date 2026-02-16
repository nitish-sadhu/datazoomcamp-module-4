with tables_unioned as (
    select 
        *,
        'green' as service_type 
    from {{ ref('stg_green_tripdata') }}
    union all
    select 
        *,
        'yellow' as service_type 
    from {{ ref('stg_yellow_tripdata') }}
), 

table_refined as (
select 
    md5(
        cast(vendor_id as varchar) ||
        cast(pickup_location_id as varchar) ||
        cast(dropoff_location_id as varchar) ||
        cast(pickup_datetime as varchar) ||
        cast(dropoff_datetime as varchar)
    ) as trip_id,
    *
from tables_unioned
where cast(pickup_datetime as date) >= '2019-01-01' and 
        cast(pickup_datetime as date) < '2021-01-01' /*and 
        cast(dropoff_datetime as date) >= '2019-01-01' and 
        cast(dropoff_datetime as date) < '2021-01-01'*/
)

select * from table_refined