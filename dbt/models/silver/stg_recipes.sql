{{ config(materialized='view') }}

select
    source_id,
    nullif(trim(title), '') as title,
    ingredients,
    recipe_url,
    servings,
    kcal_per_serving,
    nullif(trim(category), '') as category,
    total_kcal
from {{ source('bronze', 'recipes') }}
where source_id is not null
  and title is not null
  and kcal_per_serving between 1 and 3000
