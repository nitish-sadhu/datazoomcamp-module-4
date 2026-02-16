## staging:
    stg_green_tripdata - staging table for green_tripdata
    stg_yellow_tripdata - staging table for yellow_tripdata
## intermediate:
    int_union_tripdata - 
        - Intermediate table. 
        - Perfomed Union all on 'stg_green_tripdata' and 'stg_green_tripdata'.
        - Added a unique id 'trip_id'.
        - Filtered the data for 2019 and 2020.
## marts:
    fct_trips - fact table for trips.
    fct_monthly_zone_revenue - fact table for revenue per zone per month.
    dim_locations - dimension table for locations(zones). referred from taxi_zone_lookup.csv seed. Joins to fct_trips using 'pickup_location_id' and    'dropoff_location_id'.
    dim_payment_type - dimension table for payment_types. Joins to fct_trips using 'payment_type'
    dim_vendors - dimension table for vendor details.

## macros
    get_payment_type - macro to get the payment type details.
    get_vendor_names - macro to get the vendor name details.

## seeds
    taxi_zone_lookup.csv - lookup table for taxi zone/location details.
