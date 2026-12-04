@id("0e1f0a00-0000-4000-8000-00000000a118")
@nodeType("SQLWork")
@description("Wrong name test: new table in a location mapped to a database that does not exist")
SELECT `c`.`cust_id` AS `cust_id` @id("dHa001"), `c`.`segment` AS `segment` @id("dHa002")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
