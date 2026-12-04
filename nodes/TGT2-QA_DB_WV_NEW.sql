@id("0e1f0a00-0000-4000-8000-00000000a119")
@nodeType("SQLWork")
@materializationType("view")
@description("Wrong name test: new view in a location mapped to a database that does not exist")
SELECT `c`.`cust_id` AS `cust_id`, `c`.`segment` AS `segment`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
