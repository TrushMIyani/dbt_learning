{{
    config(

        materialized = 'incremental',
        on_schema_changes = 'fail'
    )

}}

with stg_test_data as (
    select *
    from {{ ref('src_test_data') }}
    {% if is_incremental() %}
    where updated_at > (select max(updated_at) from {{ this }})
    {% endif %}

)

select *
from stg_test_data
