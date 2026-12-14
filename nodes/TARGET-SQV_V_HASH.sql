@id("0e1f0a00-0000-4000-8000-0000000a7021")
@nodeType("SQLView")
@materializationType("view")
@description("SQL View test: @inHash + get_hash, and @disableTests with a failing node test and a failing @uniqueness (no test may run)")
@disableTests
@tests("SELECT 1 FROM {{ this }}", true, "After")
SELECT
    `b`.`id`    AS `id`    @id("sqvh01") @inHash("GH_V", 1),
    `b`.`name`  AS `name`  @id("sqvh02") @inHash("GH_V", 2),
    `b`.`amt`   AS `amt`   @id("sqvh03") @uniqueness,
    {{ get_hash('GH_V', 'SHA256') }} AS `GH_V` @id("sqvh04") @description("SHA256 of id and name")
FROM {{ ref('TARGET', 'SQV_BASE_T') }} `b`
