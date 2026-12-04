@id("0e1f0a00-0000-4000-8000-00000000a106")
@nodeType("SQLDimension")
@engine("MergeTree")
@partitionBy("`segment`")
@mergeStrategy("changeTracking")
@description("DB default test: Dimension SCD1 - column added")
SELECT
    `c`.`cust_id` AS `cust_id` @id("d6a001") @isBusinessKey,
    `c`.`segment` AS `segment` @id("d6a002"),
    `c`.`balance` AS `balance` @id("d6a003"),
    now64(6)            AS `SYSTEM_CREATE_DATE` @id("d6a090") @isSystemCreateDate,
    now64(6)            AS `SYSTEM_UPDATE_DATE` @id("d6a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
