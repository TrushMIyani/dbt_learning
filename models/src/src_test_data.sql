with src_listing as (
SELECT *
FROM {{ source('airbnb','hosts') }}

)

SELECT id , name, is_superhost, created_at,updated_at from src_listing


