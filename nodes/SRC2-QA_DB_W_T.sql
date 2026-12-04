@id("0e1f0a00-0000-4000-8000-00000000a101")
@nodeType("SQLWork")
@description("DB default test: Work table - column added")
SELECT
    `c`.`cust_id` AS `cust_id` @id("d1a001"),
    `c`.`segment` AS `segment` @id("d1a002"),
    `c`.`balance` AS `balance` @id("d1a003"),
    toString(`c`.`cust_id`) AS `cust_txt` @id("d1a004")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
