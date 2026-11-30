@id("0e1f0a00-0000-4000-8000-0000000003cb")
@nodeType("SQLWork")
@materializationType("view")
@final
@description("Settings matrix view: SELECT ends with its own SETTINGS max_threads = 2 - wrapped as written")
SELECT `u`.`cust_id` AS `cust_id`, `u`.`city` AS `city`
FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} `u`
SETTINGS max_threads = 2
