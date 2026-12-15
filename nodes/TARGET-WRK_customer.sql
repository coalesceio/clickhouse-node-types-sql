@id("1963ac3d-3468-41bf-9203-9842a146cb0a")
@nodeType("SQLWork")
@orderBy("`c_custkey`")
SELECT
    `c_custkey`    AS `c_custkey`    @id("c6537a"),
    `c_name`       AS `c_name`       @id("1e9fd3"),
    `c_address`    AS `c_address`    @id("6a5330"),
    `c_nationkey`  AS `c_nationkey`  @id("9cf728"),
    `c_phone`      AS `c_phone`      @id("fc3b7b"),
    `c_acctbal`    AS `c_acctbal`    @id("fa502f"),
    `c_mktsegment` AS `c_mktsegment` @id("2e0b1e"),
    `c_comment`    AS `c_comment`    @id("894e55")
FROM {{ ref('SRC', 'customer') }} `customer`