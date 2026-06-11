{{ config(
    materialized='incremental',
    unique_key='HOST_ID'
)}}

SELECT 
    HOST_ID,
    REPLACE(HOST_NAME, ' ', '') AS HOST_NAME,
    HOST_SINCE,
    IS_SUPERHOST,
    RESPONSE_RATE,
    CASE 
         WHEN RESPONSE_RATE < 50 THEN 'Low'
         WHEN RESPONSE_RATE >= 50 AND RESPONSE_RATE < 80 THEN 'Medium'
         ELSE 'High'
    END AS RESPONSE_RATE_QUALITY,
    CREATED_AT
    FROM {{ ref('bronze_hosts') }}
