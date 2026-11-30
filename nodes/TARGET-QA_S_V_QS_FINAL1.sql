@id("0e1f0a00-0000-4000-8000-0000000003c7")
@nodeType("SQLWork")
@materializationType("view")
@querySettings("final = 1")
@description("Settings matrix view: @querySettings final = 1 without @final - reads with FINAL, no warning")
SELECT `u`.`cust_id` AS `cust_id`, `u`.`city` AS `city`
FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} `u`
