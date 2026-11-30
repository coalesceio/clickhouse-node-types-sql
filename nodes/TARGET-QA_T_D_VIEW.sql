@id("0e1f0a00-0000-4000-8000-0000000003d3")
@nodeType("SQLDimension")
@materializationType("view")
@querySettings("final = 1", "join_use_nulls = 1")
@description("Dimension view with system columns, @querySettings final / join_use_nulls")
SELECT
    generateUUIDv4()                                AS `T3_KEY`       @id("d3a000") @isSurrogateKey,
    `c`.`cust_id`                                   AS `cust_id`      @id("d3a001") @isBusinessKey @not_null @uniqueness,
    CAST(`r`.`region_name` AS Nullable(String))      AS `region_name`  @id("d3a002") @isChangeTracking,
    1                                               AS `SYSTEM_VERSION`      @id("d3a090") @isSystemVersion,
    'Y'                                             AS `SYSTEM_CURRENT_FLAG` @id("d3a091") @isSystemCurrentFlag,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE` @id("d3a092") @isSystemEndDate,
    now64(6)                                        AS `SYSTEM_CREATE_DATE`  @id("d3a093") @isSystemCreateDate,
    now64(6)                                        AS `SYSTEM_UPDATE_DATE`  @id("d3a094") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
