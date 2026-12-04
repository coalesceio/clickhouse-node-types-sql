@id("0e1f0a00-0000-4000-8000-00000000a005")
@nodeType("SQLDimension")
@engine("MergeTree")
@mergeStrategy("changeTracking")
@description("Regression: Dimension SCD1 - rename column, Decimal scale, add column")
SELECT
    `c`.`cust_id`     AS `cust_id`     @id("r5a001") @isBusinessKey,
    `c`.`segment`     AS `segment_new` @id("r5a002"),
    CAST(`c`.`balance` AS Decimal(18, 4)) AS `balance` @id("r5a003"),
    `c`.`region_id`   AS `region_id`   @id("r5a004"),
    now64(6)            AS `SYSTEM_CREATE_DATE` @id("r5a090") @isSystemCreateDate,
    now64(6)            AS `SYSTEM_UPDATE_DATE` @id("r5a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
