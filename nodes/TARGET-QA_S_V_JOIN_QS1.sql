@id("0e1f0a00-0000-4000-8000-0000000003ca")
@nodeType("SQLWork")
@materializationType("view")
@querySettings("join_use_nulls = 1")
@description("Settings matrix view: JOIN, no annotation, @querySettings join_use_nulls = 1 - NULL, no differ warning")
SELECT
    `c`.`cust_id` AS `cust_id`,
    CAST(`r`.`region_name` AS Nullable(String)) AS `region_name`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
