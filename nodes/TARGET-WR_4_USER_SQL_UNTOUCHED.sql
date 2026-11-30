@id("0e1f0a00-0000-4000-8000-0000000003e4")
@nodeType("SQLWork")
@description("Wrapper reason 4 - the user's SQL is not touched: it ends with its own SETTINGS max_threads = 1, join_use_nulls = 0, which stays exactly as written and wins inside it (unmatched regions are ''). The Coalesce settings go on the wrapper around it.")
SELECT
    `c`.`cust_id`       AS `cust_id`,
    `r`.`region_name`   AS `region_name`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
SETTINGS max_threads = 1, join_use_nulls = 0
