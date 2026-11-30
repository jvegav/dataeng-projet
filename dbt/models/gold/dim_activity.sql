select d.*
from {{ ref('stg_activities') }} s
join dw.dim_activity d using (activity_key)
