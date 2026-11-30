select d.*
from {{ ref('stg_restaurants') }} s
join dw.dim_restaurant d using (source_id)
