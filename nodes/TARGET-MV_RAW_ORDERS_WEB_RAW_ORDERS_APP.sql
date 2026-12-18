@id("8d1a02a3-ff12-47f6-a734-9354b15e693a")
@nodeType("SQLMaterializedView")
@mv("RAW_ORDERS_APP", "SELECT `app_txn_id`, `country_code`, `amount_cents`, `event_ts` FROM {{ ref('SRC', 'RAW_ORDERS_APP') }}")
@mv("RAW_ORDERS_WEB", "SELECT `web_order_id`, `country_name`, `amount_usd`, `created_at` FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }}")

SELECT
    `app_txn_id` AS `app_txn_id` @id("ac6b97"),
    `country_code` AS `country_code` @id("b90cf0"),
    `amount_cents` AS `amount_cents` @id("163c14"),
    `event_ts` AS `event_ts` @id("6f2a08")
FROM {{ ref('SRC', 'RAW_ORDERS_APP') }}