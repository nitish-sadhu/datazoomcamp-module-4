with trips_distinct as (
    select 
        distinct * 
    from {{ ref("int_trips_unioned") }}
)

select * from trips_distinct