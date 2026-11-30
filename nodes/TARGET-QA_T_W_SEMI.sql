@id("0e1f0a00-0000-4000-8000-0000000003d1")
@nodeType("SQLWork")
@description("Work SQL ending with a semicolon")
SELECT
    `c`.`cust_id`  AS `cust_id`,
    `c`.`segment`  AS `segment`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
WHERE `c`.`cust_id` > 0;
