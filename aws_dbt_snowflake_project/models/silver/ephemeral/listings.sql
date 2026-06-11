{{config (
    materialized='ephemeral',
    schema='silver'
)}}

WITH listings AS
(
    SELECT
        LISTING_ID,
        HOST_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        PRICE_PER_NIGHT_TAG
        CREATED_AT

    FROM {{ ref('silver_listings') }}
)

SELECT * FROM listings