@id("0e1f0a00-0000-4000-8000-00000000a122")
@nodeType("SQLDimension")
@materializationType("view")
@description("DB default test: Dimension view - description changed")
SELECT
    `w`.`cust_id`                                   AS `cust_id`  @id("dKa001") @isBusinessKey,
    `w`.`segment`                                   AS `segment`  @id("dKa002") @isChangeTracking,
    now64(6)                                        AS `SYSTEM_CREATE_DATE`  @id("dKa093") @isSystemCreateDate,
    now64(6)                                        AS `SYSTEM_UPDATE_DATE`  @id("dKa094") @isSystemUpdateDate
FROM {{ ref('SRC2', 'QA_DB_W_T') }} `w`
