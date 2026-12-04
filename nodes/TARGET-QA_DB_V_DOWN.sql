@id("0e1f0a00-0000-4000-8000-00000000a111")
@nodeType("SQLWork")
@materializationType("view")
@description("DB default test: view reading QA_DB_W_T")
SELECT `t`.`cust_id` AS `cust_id`, `t`.`segment` AS `segment`
FROM {{ ref('SRC2', 'QA_DB_W_T') }} `t`
