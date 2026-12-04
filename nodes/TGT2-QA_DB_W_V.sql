@id("0e1f0a00-0000-4000-8000-00000000a104")
@nodeType("SQLWork")
@materializationType("view")
@description("DB default test: view - column description")
SELECT
    `c`.`cust_id` AS `cust_id` @description("customer id"),
    `c`.`segment` AS `segment`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
