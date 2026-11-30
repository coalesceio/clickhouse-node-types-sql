@id("0e1f0a00-0000-4000-8000-0000000003d0")
@nodeType("SQLDimension")
@engine("ReplacingMergeTree")
@querySettings("final = 1")
@zeroKey
@description("RMT SCD2 like QA_D6_RMT_SCD2, with @querySettings final = 1: must read its own target with FINAL even when readWithFinal = false")
SELECT
    generateUUIDv4()                            AS `T1_KEY`       @id("d0a000") @isSurrogateKey @defaultValue("generateUUIDv4()") @uniqueness,
    `s`.`cust_id`                               AS `cust_id`      @id("d0a001") @isBusinessKey @not_null,
    toUInt32(intDiv(toUnixTimestamp(now()), 60)) AS `minute_marker` @id("d0a002") @isChangeTracking,
    1                                           AS `SYSTEM_VERSION`      @id("d0a090") @isSystemVersion,
    'Y'                                         AS `SYSTEM_CURRENT_FLAG` @id("d0a091") @isSystemCurrentFlag,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE` @id("d0a092") @isSystemEndDate,
    now64(6)                                    AS `SYSTEM_CREATE_DATE`  @id("d0a093") @isSystemCreateDate,
    now64(6)                                    AS `SYSTEM_UPDATE_DATE`  @id("d0a094") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_DIM') }} `s`
WHERE `s`.`cust_id` IN (1, 2)
