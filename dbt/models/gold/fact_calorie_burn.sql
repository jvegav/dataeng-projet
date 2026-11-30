select f.*
from dw.fact_calorie_burn f
join {{ ref('dim_recipe') }} r using (recipe_key)
join {{ ref('dim_restaurant') }} rs using (restaurant_key)
join {{ ref('dim_activity') }} a using (activity_key)
