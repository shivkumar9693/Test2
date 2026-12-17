CREATE DATABASE IF NOT EXISTS APTRC22ED0_DB;
CREATE SCHEMA IF NOT EXISTS APTRC22ED0_DB.RAW;
CREATE SCHEMA IF NOT EXISTS APTRC22ED0_DB.SILVER;
CREATE SCHEMA IF NOT EXISTS APTRC22ED0_DB.GOLD;

CREATE OR REPLACE TABLE APTRC22ED0_DB.RAW.ORDERS (
  id STRING,
  customer_id INT,
  order_value DECIMAL(10,2),
  status STRING,
  order_time TIMESTAMP,
  region STRING,
  metadata VARIANT
);

INSERT INTO APTRC22ED0_DB.RAW.ORDERS (id, customer_id, order_value, status, order_time, region, metadata)
SELECT column1, column2, column3, column4, column5, column6, PARSE_JSON(column7)
FROM VALUES
  ('1', 101, 250.00, 'shipped', '2024-04-01 08:00:00'::TIMESTAMP, 'US', '{"src":"web"}'),
  ('2', 102, 120.50, 'pending', '2024-04-01 09:00:00', 'EU', '{"src":"mobile"}'),
  ('3', 101, 300.00, 'shipped', '2024-04-01 10:00:00', 'US', '{"src":"web"}'),
  ('4', 103, NULL, 'shipped', '2024-04-01 11:00:00', 'APAC', '{"src":"web"}'),
  ('5', 104, 175.25, 'cancelled', '2024-04-01 12:00:00', 'EU', '{"src":"mobile"}'),
  ('6', 105, 999.99, 'pending', '2024-04-01 13:00:00', 'US', '{"src":"web"}'),
  ('7', 101, 250.00, 'shipped', '2024-04-01 14:00:00', 'US', '{"src":"web"}'),
  ('8', 106, -50.00, 'pending', '2024-04-01 15:00:00', 'EU', '{"src":"mobile"}'),
  ('9', 107, 450.00, 'shipped', '2024-04-01 16:00:00', 'APAC', '{"src":"web"}'),
  ('10', 102, 120.50, 'shipped', '2024-04-01 17:00:00', 'EU', '{"src":"mobile"}')
;