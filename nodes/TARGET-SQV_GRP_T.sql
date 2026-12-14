@id("0e1f0a00-0000-4000-8000-0000000a7002")
@nodeType("SQLWork")
@description("SQL View test: lookup table for joins (grp 2 has no row)")
@orderBy("`grp`")
SELECT
    CAST(`c1` AS UInt32)  AS `grp` @id("sqvb01"),
    CAST(`c2` AS String)  AS `grp_name` @id("sqvb02")
FROM values('c1 UInt32, c2 String', (1, 'group-one'))
