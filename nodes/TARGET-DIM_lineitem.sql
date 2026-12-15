@id("e348ae86-2f14-49b5-bd92-f83592b7a12f")
@nodeType("SQLDimension")
SELECT
    generateUUIDv4()                                    AS `DIM_lineitem_KEY`    @id("7083e3") @isSurrogateKey @defaultValue("generateUUIDv4()"),
    `l_orderkey`                                        AS `l_orderkey`          @id("86aa68") @isBusinessKey,
    `l_partkey`                                         AS `l_partkey`           @id("32e521"),
    `l_suppkey`                                         AS `l_suppkey`           @id("bfb324"),
    `l_linenumber`                                      AS `l_linenumber`        @id("d93457"),
    `l_quantity`                                        AS `l_quantity`          @id("f20ab1"),
    `l_extendedprice`                                   AS `l_extendedprice`     @id("ca17ef"),
    `l_discount`                                        AS `l_discount`          @id("903c32"),
    `l_tax`                                             AS `l_tax`               @id("cbb620"),
    `l_returnflag`                                      AS `l_returnflag`        @id("30aeaf"),
    `l_linestatus`                                      AS `l_linestatus`        @id("29b1dd"),
    `l_shipdate`                                        AS `l_shipdate`          @id("480c9f"),
    `l_commitdate`                                      AS `l_commitdate`        @id("da6714"),
    `l_receiptdate`                                     AS `l_receiptdate`       @id("cb06d5"),
    `l_shipinstruct`                                    AS `l_shipinstruct`      @id("3a802a"),
    `l_shipmode`                                        AS `l_shipmode`          @id("57b922"),
    `l_comment`                                         AS `l_comment`           @id("d0b921"),
    1                                                   AS `SYSTEM_VERSION`      @id("eb360d") @isSystemVersion,
    'Y'                                                 AS `SYSTEM_CURRENT_FLAG` @id("dc14c9") @isSystemCurrentFlag,
    now64(6)                                            AS `SYSTEM_CREATE_DATE`  @id("5528c0") @isSystemCreateDate,
    now64(6)                                            AS `SYSTEM_UPDATE_DATE`  @id("1a9eb4") @isSystemUpdateDate,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE`     @id("c9e162") @isSystemEndDate
FROM {{ ref('TARGET', 'WRK_lineitem') }} `WRK_lineitem`