@id("0e1f0a00-0000-4000-8000-000000000231")
@nodeType("SQLWork")
@materializationType("view")
SELECT
    `u`.`cust_id`       AS `cust_id` @description("Recreated with the query settings wrapper"),
    `u`.`segment`       AS `segment`,
    `u`.`balance`       AS `balance`
FROM {{ ref('TARGET', 'QA_W_ORD_UP_RECREATE') }} `u`
