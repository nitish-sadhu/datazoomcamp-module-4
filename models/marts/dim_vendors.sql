select 
    distinct vendor_id,
    {{ get_vendor_names(vendor_id) }}
from {{ ref("int_trips_unioned") }}