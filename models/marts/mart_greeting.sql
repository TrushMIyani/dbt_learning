select
    id,
    upper(name) as name_upper,
    is_superhost
from {{ ref('stg_test') }}
