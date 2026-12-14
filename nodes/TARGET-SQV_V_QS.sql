@id("0e1f0a00-0000-4000-8000-0000000a7006")
@nodeType("SQLView")
@materializationType("view")
@description("SQL View test: @querySettings overriding @final (warning expected)")
@querySettings("max_threads = 4", "final = 0")
SELECT `b`.`id` AS `id` @id("sqvf01"), `b`.`amt` AS `amt` @id("sqvf02") @not_null
FROM {{ ref('TARGET', 'SQV_BASE_T') }} `b`
