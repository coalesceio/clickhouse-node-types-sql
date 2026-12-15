@id("2c758a2e-7f56-4d32-8df1-2b7fa5a4785d")
@nodeType("SQLDimension")
SELECT
    generateUUIDv4()                                    AS `DIM_part_KEY`        @id("2e5f6e") @isSurrogateKey @defaultValue("generateUUIDv4()"),
    `p_partkey`                                         AS `p_partkey`           @id("1d3793") @isBusinessKey,
    `p_name`                                            AS `p_name`              @id("c2d4c1"),
    `p_mfgr`                                            AS `p_mfgr`              @id("7046f7"),
    `p_brand`                                           AS `p_brand`             @id("b4d9f7"),
    `p_type`                                            AS `p_type`              @id("cd919a"),
    `p_size`                                            AS `p_size`              @id("004230"),
    `p_container`                                       AS `p_container`         @id("66cbbe"),
    `p_retailprice`                                     AS `p_retailprice`       @id("ec5b41"),
    `p_comment`                                         AS `p_comment`           @id("4d4b1e"),
    1                                                   AS `SYSTEM_VERSION`      @id("4deea3") @isSystemVersion,
    'Y'                                                 AS `SYSTEM_CURRENT_FLAG` @id("810394") @isSystemCurrentFlag,
    now64(6)                                            AS `SYSTEM_CREATE_DATE`  @id("b84742") @isSystemCreateDate,
    now64(6)                                            AS `SYSTEM_UPDATE_DATE`  @id("2155ac") @isSystemUpdateDate,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE`     @id("96a26c") @isSystemEndDate
FROM {{ ref('TARGET', 'WRK_part') }} `WRK_part`