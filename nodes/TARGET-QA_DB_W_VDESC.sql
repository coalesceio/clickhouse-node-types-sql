@id("0e1f0a00-0000-4000-8000-00000000a105")
@nodeType("SQLWork")
@description("DB default test: was a view, now a table")
SELECT `c`.`cust_id` AS `cust_id`, `c`.`segment` AS `segment`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
