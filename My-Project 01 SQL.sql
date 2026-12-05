---Soal 1---

select
*
from bigquery-public-data.thelook_ecommerce.products
limit 20;

---Soal 2---

Select name, category, brand, retail_price
from bigquery-public-data.thelook_ecommerce.products
where retail_price > 100
order by retail_price DESC;


---Soal 3---

select category,
  count(*) as total_product
from bigquery-public-data.thelook_ecommerce.products
group by category
Order by total_product DESC;


---Soal 4---

select o.order_id, o.status, o.created_at, u.first_name, u.last_name
from bigquery-public-data.thelook_ecommerce.orders as o
inner join bigquery-public-data.thelook_ecommerce.users as u on o.user_id = u.id;


---Soal 5---
SELECT 
  p.category AS kategori,
  SUM(oi.sale_price) AS total_penjualan
FROM 
  `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN 
  `bigquery-public-data.thelook_ecommerce.products` AS p
  ON oi.product_id = p.id
GROUP BY 
  p.category
ORDER BY 
  total_penjualan DESC;