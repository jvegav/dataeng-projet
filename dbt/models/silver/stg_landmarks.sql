{{ config(materialized='view') }}

select source_id, nullif(trim(building_name), '') as building_name,
       address, commune, insee_code, lat, lon
from {{ source('bronze', 'landmarks') }}
where source_id is not null and building_name is not null
  and lat between 45.4 and 46.1 and lon between 4.5 and 5.3
