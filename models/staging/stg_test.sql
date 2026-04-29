with stg_test_data as (
select * from {{ ref('src_test_data')}}

)

select * from stg_test_data
