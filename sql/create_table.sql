CREATE DATABASE IF NOT EXISTS zomato_analysis;
USE zomato_analysis;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id           BIGINT PRIMARY KEY,
    customer_id        CHAR(64) NOT NULL,
    restaurant_id      INT NOT NULL,
    restaurant_name    VARCHAR(50) NOT NULL,
    area               VARCHAR(50) NOT NULL,
    order_time         DATETIME NOT NULL,
    order_status       VARCHAR(30) NOT NULL,
    distance_km        DECIMAL(4,1),
    subtotal           DECIMAL(10,2),
    packaging          DECIMAL(10,2),
    promo_discount     DECIMAL(10,2),
    flat_discount      DECIMAL(10,2),
    gold_discount      DECIMAL(10,2),
    brand_discount     DECIMAL(10,2),
    order_value        DECIMAL(10,2),
    rating             TINYINT,
    prep_minutes       DECIMAL(6,2),
    rider_wait_minutes DECIMAL(6,2),
    order_date         DATE,
    order_month        CHAR(7),
    order_weekday      VARCHAR(10),
    order_hour         TINYINT,
    item_count         INT,
    total_discount     DECIMAL(10,2),
    is_delivered       TINYINT
);
