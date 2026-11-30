@id("0e1f0a00-0000-4000-8000-0000000003d4")
@nodeType("SQLFact")
@materializationType("view")
@final
@querySettings("final = 0")
@description("Fact view: @final + @querySettings final = 0 - @querySettings wins, warning")
SELECT
    `u`.`cust_id`       AS `cust_id`      @id("d4a001") @isBusinessKey,
    `u`.`load_marker`   AS `load_marker`  @id("d4a002"),
    now64(6)            AS `SYSTEM_CREATE_DATE` @id("d4a090") @isSystemCreateDate,
    now64(6)            AS `SYSTEM_UPDATE_DATE` @id("d4a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} `u`
