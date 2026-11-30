@id("0e1f0a00-0000-4000-8000-0000000003e5")
@nodeType("SQLWork")
@querySettings("final = 0", "join_use_nulls = 0")
@description("Wrapper reason 5 - priority is predictable: @querySettings wins over the runtime parameters (readWithFinal, joinUseNulls), and a Warning: final / join_use_nulls differ from the runtime parameters stage says so. Only Coalesce settings are ranked; the user's SQL is not.")
SELECT
    `c`.`cust_id`                                       AS `cust_id`,
    CAST(`r`.`region_name` AS Nullable(String))         AS `region_name`,
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }}) AS UInt64)          AS `up_rows`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
