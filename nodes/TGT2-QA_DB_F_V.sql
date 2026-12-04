@id("0e1f0a00-0000-4000-8000-00000000a123")
@nodeType("SQLFact")
@materializationType("view")
@description("DB default test: Fact view reading QA_DB_W_T")
SELECT
    `w`.`cust_id`  AS `cust_id`  @id("dLa001") @isBusinessKey,
    `w`.`balance`  AS `balance`  @id("dLa002"),
    now64(6)       AS `SYSTEM_CREATE_DATE` @id("dLa090") @isSystemCreateDate,
    now64(6)       AS `SYSTEM_UPDATE_DATE` @id("dLa091") @isSystemUpdateDate
FROM {{ ref('SRC2', 'QA_DB_W_T') }} `w`
