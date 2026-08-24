{{ config(materialized='ephemeral') }}

with listings as
    (
        select
            listing_id,
            property_type,
            room_type,
            city,
            country,
            price_per_night_tag,
            listings_created_at

            from {{ref('obt')}}
            qualify row_number() over (
                partition by listing_id
                order by listings_created_at desc
            ) = 1

)
select * from listings
