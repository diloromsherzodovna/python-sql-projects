
### `airbnb_nyc/queries.sql`

```sql
-- 1. Tumanlar bo‘yicha o‘rtacha narx
SELECT neighbourhood_group, 
       COUNT(*) AS total_listings,
       ROUND(AVG(price), 2) AS avg_price
FROM listings
GROUP BY neighbourhood_group
ORDER BY avg_price DESC;

-- 2. Eng ko‘p sharhlangan 5 listing
SELECT name, host_name, number_of_reviews
FROM listings
ORDER BY number_of_reviews DESC
LIMIT 5;

-- 3. Xona turi bo‘yicha statistika
SELECT room_type,
       COUNT(*) AS cnt,
       ROUND(AVG(price), 2) AS avg_price,
       ROUND(AVG(minimum_nights), 1) AS avg_min_nights,
       ROUND(AVG(number_of_reviews), 1) AS avg_reviews
FROM listings
GROUP BY room_type;

-- 4. Yil davomida eng band (kam mavjud) listinglar
SELECT name, host_name, availability_365, price
FROM listings
WHERE availability_365 < 10
ORDER BY availability_365
LIMIT 10;