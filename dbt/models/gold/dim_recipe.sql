select d.*
from {{ ref('stg_recipes') }} s
join dw.dim_recipe d using (source_id)
