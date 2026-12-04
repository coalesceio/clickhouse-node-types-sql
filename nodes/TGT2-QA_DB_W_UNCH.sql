@id("0e1f0a00-0000-4000-8000-00000000a110")
@nodeType("SQLWork")
@orderBy("`cust_id`")
@description("DB default test: alter + move to another database")
SELECT `c`.`cust_id` AS `cust_id` @id("dAa001"), `c`.`segment` AS `segment` @id("dAa002"), `c`.`balance` AS `balance` @id("dAa003")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
