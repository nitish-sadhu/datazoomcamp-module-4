select 
    --ID
    cast(VendorID as int) as vendor_id,
    cast(RatecodeID as int) as ratecode_id,
    cast(PULocationID as int) as pickup_location_id,
    cast(DOLocationID as int) as dropoff_location_id,

    --timestamps
    cast(tpep_pickup_datetime as timestamp) as pickup_datetime,
    cast(tpep_dropoff_datetime as timestamp) as dropoff_datetime,

    --trip details
    cast(passenger_count as int) as passenger_count,
    cast(trip_distance as float) as trip_distance,
    1 as trip_type,
    store_and_fwd_flag,

    --payment details
    cast(fare_amount as numeric) as fare_amount,
    cast(tip_amount as float) as tip_amount,
    cast(total_amount as float) as total_amount,
    cast(payment_type as int) as payment_type,
    
    --charges
    cast(extra as numeric) as extra,
    cast(mta_tax as numeric) as mta_tax,
    cast(tolls_amount as numeric) as tolls_amount,
    0 as ehail_fee,
    cast(improvement_surcharge as numeric) as improvement_surcharge,
    cast(congestion_surcharge as numeric) as congestion_surcharge
from {{ source('raw_data', 'yellow_tripdata') }}
where vendor_id is not null
