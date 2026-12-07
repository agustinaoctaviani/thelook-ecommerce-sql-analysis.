--- 1. Analisis produk
SELECT
 name,
 category,
 department,
 brand,
 retail_price,
FROM `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;
--- 2. Identifikasi produk premium
SELECT
 name,
 category,
 brand,
 retail_price,
 FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE retail_price > 100
ORDER BY retail_price DESC;
--- 3.Evaluasi kategori produk
SELECT
COUNT (*) AS total_product,
category,
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY total_product DESC;
--- 4.Mengenal pelanggan dan pesanan
SELECT
o.order_id,
o.status,
u.first_name,
u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders`o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users`u
ON o.user_id = u.id;
--- 5.Analisis penjualan per kategori
SELECT
  p.category,
  SUM(oi.sale_price) AS total_penjualan
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
  ON oi.product_id = p.id
GROUP BY p.category
ORDER BY total_penjualan DESC;
