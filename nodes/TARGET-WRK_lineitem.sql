@id("29ed8df4-fd48-4854-b971-07909713d9d5")
@nodeType("SQLWork")
@orderBy("`l_orderkey`", "`l_linenumber`")
SELECT
    `l_orderkey`      AS `l_orderkey`      @id("e19fc5"),
    `l_partkey`       AS `l_partkey`       @id("90bdbc"),
    `l_suppkey`       AS `l_suppkey`       @id("df9af3"),
    `l_linenumber`    AS `l_linenumber`    @id("ace05f"),
    `l_quantity`      AS `l_quantity`      @id("2771f1"),
    `l_extendedprice` AS `l_extendedprice` @id("c23b4e"),
    `l_discount`      AS `l_discount`      @id("3cd4c6"),
    `l_tax`           AS `l_tax`           @id("d5d112"),
    `l_returnflag`    AS `l_returnflag`    @id("29df0b"),
    `l_linestatus`    AS `l_linestatus`    @id("822c45"),
    `l_shipdate`      AS `l_shipdate`      @id("48d879"),
    `l_commitdate`    AS `l_commitdate`    @id("b25619"),
    `l_receiptdate`   AS `l_receiptdate`   @id("29fd7f"),
    `l_shipinstruct`  AS `l_shipinstruct`  @id("e06bed"),
    `l_shipmode`      AS `l_shipmode`      @id("43310a"),
    `l_comment`       AS `l_comment`       @id("28e170")
FROM {{ ref('SRC', 'lineitem') }} `lineitem`