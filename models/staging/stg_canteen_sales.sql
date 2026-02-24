with source as (

    select * from {{ source('canteen_raw','CANTEEN_SALES') }}

),

renamed as (

    select
        to_date(DATE)                     as order_date,
        TIME                              as order_time,
        ITEM                              as product_name,
        PRICE                             as unit_price,
        QUANTITY                          as quantity_sold,
        TOTAL                             as total_amount,
        CUSTOMER_ID                       as customer_id,
        PAYMENT_METHOD                    as payment_method,
        EMPLOYEE_ID                       as employee_id,
        CUSTOMER_SATISFACTION             as customer_rating,
        WEATHER                           as weather,
        SPECIAL_OFFERS                    as special_offer_flag

    from source

)

select * from renamed