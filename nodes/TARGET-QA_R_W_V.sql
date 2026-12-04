@id("0e1f0a00-0000-4000-8000-00000000a002")
@nodeType("SQLWork")
@materializationType("view")
@description("Regression: Work view - add column, String to LowCardinality")
SELECT
    `c`.`cust_id`     AS `cust_id`,
    CAST(`c`.`segment` AS LowCardinality(String)) AS `segment`,
    `c`.`balance`     AS `balance`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
