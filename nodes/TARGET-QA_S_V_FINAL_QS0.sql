@id("0e1f0a00-0000-4000-8000-0000000003c8")
@nodeType("SQLWork")
@materializationType("view")
@final
@querySettings("final = 0")
@description("Settings matrix view: @final + @querySettings final = 0 - @querySettings wins, warning")
SELECT `u`.`cust_id` AS `cust_id`, `u`.`city` AS `city`
FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} `u`
