{{config (
    materialized='ephemeral',
    schema='silver'
)}}

WITH hosts AS
(
    SELECT
        HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        RESPONSE_RATE_QUALITY
    FROM {{ ref('silver_hosts') }}
)

SELECT * FROM hosts