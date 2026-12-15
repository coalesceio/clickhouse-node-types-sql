@id("1e1c5fbc-92a3-4c62-af7a-74f7ccfb1354")
@nodeType("SQLDimension")
SELECT
    generateUUIDv4()                                    AS `DIM_customer_KEY`    @id("8a2505") @isSurrogateKey @defaultValue("generateUUIDv4()"),
    `c_custkey`                                         AS `c_custkey`           @id("89a954") @isBusinessKey,
    `c_name`                                            AS `c_name`              @id("2ab35a"),
    `c_address`                                         AS `c_address`           @id("b44624"),
    `c_nationkey`                                       AS `c_nationkey`         @id("86d497"),
    `c_phone`                                           AS `c_phone`             @id("f3186d"),
    `c_acctbal`                                         AS `c_acctbal`           @id("51c699"),
    `c_mktsegment`                                      AS `c_mktsegment`        @id("69d136"),
    `c_comment`                                         AS `c_comment`           @id("3c2385"),
    1                                                   AS `SYSTEM_VERSION`      @id("14a3e3") @isSystemVersion,
    'Y'                                                 AS `SYSTEM_CURRENT_FLAG` @id("680a7d") @isSystemCurrentFlag,
    now64(6)                                            AS `SYSTEM_CREATE_DATE`  @id("f00bbc") @isSystemCreateDate,
    now64(6)                                            AS `SYSTEM_UPDATE_DATE`  @id("6cdabc") @isSystemUpdateDate,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE`     @id("901ae2") @isSystemEndDate
FROM {{ ref('TARGET', 'WRK_customer') }} `WRK_customer`