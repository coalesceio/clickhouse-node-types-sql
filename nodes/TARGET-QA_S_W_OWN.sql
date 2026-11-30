@id("0e1f0a00-0000-4000-8000-0000000003c3")
@nodeType("SQLWork")
@description("Settings matrix: SELECT ends with its own SETTINGS final = 0 - wrapped as written, acts inside only")
SELECT
    `c`.`cust_id`                                                AS `cust_id`,
    CAST(`r`.`region_name` AS Nullable(String))                 AS `region_name`,
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }}) AS UInt64)                  AS `up_rows`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
SETTINGS final = 0
