@id("0e1f0a00-0000-4000-8000-0000000003c9")
@nodeType("SQLWork")
@materializationType("view")
@joinUseNulls
@querySettings("join_use_nulls = 0")
@description("Settings matrix view: @joinUseNulls + @querySettings join_use_nulls = 0 - @querySettings wins, warning")
SELECT
    `c`.`cust_id` AS `cust_id`,
    `r`.`region_name` AS `region_name`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
