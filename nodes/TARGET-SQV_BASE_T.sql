@id("0e1f0a00-0000-4000-8000-0000000a7001")
@nodeType("SQLWork")
@description("SQL View test: base table")
@orderBy("`id`")
SELECT
    CAST(`c1` AS UInt32)          AS `id` @id("sqva01"),
    CAST(`c2` AS String)          AS `name` @id("sqva02"),
    CAST(`c3` AS Decimal(12, 2))  AS `amt` @id("sqva03"),
    CAST(`c4` AS UInt32)          AS `grp` @id("sqva04")
FROM values('c1 UInt32, c2 String, c3 Decimal(12, 2), c4 UInt32', (1, 'base-a', 10.00, 1), (2, 'base-b', 20.00, 1), (3, 'base-c', 30.00, 2), (3, 'base-c', 30.00, 2))
