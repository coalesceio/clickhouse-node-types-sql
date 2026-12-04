@id("0e1f0a00-0000-4000-8000-00000000a103")
@nodeType("SQLWork")
@orderBy("`cust_id`")
@description("DB default test: Work table - ORDER BY changed (recreate)")
SELECT `c`.`cust_id` AS `cust_id` @id("d3a001"), `c`.`segment` AS `segment` @id("d3a002")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
