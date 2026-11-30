select d.*
from {{ ref('stg_landmarks') }} s
join dw.dim_landmark d using (source_id)
