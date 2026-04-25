      select * from `workspace`.`default`.`car_sales_data` limit 1000;

SELECT
      year,
      make,
      model,
      trim,
     transmission, 
     body,
      state AS region,
     condition,
      odometer AS mileage,
      color,
      interior,
      seller,
      mmr AS cost_price,
      sellingprice,
to_timestamp(regexp_replace(saledate, '^\\w{3} ', ''), 'MMM dd yyyy HH:mm:ss') AS sale_date,
sellingprice AS total_revenue,
((sellingprice - mmr) / sellingprice) * 100 AS profit_margin,
CASE
    WHEN ((sellingprice - mmr) / sellingprice) * 100 >= 20 THEN 'High_Margin'
    WHEN ((sellingprice - mmr) / sellingprice) * 100 BETWEEN 10 AND 19 THEN 'Medium_Margin'
    ELSE 'Low Margin'
  END AS performance_tier,
CASE
         WHEN odometer <  20000 THEN '0-20k'
         WHEN odometer <  50000 THEN '20k-50k'
         WHEN odometer < 100000 THEN '50k-100k'
         WHEN odometer < 150000 THEN '100k-150k'
          ELSE '150k+'
       END AS mileage_bucket,
CASE
    WHEN sellingprice < 10000 THEN 'Budget'
    WHEN sellingprice BETWEEN 10000 AND 30000 THEN 'Mid-range'
    ELSE 'Premium'
  END AS price_category,
CASE 
     WHEN (YEAR(to_timestamp(regexp_replace(saledate, '^\\w{3} ', ''), 'MMM dd yyyy HH:mm:ss')) - year) <= 3 THEN 'New'
     WHEN (YEAR(to_timestamp(regexp_replace(saledate, '^\\w{3} ', ''), 'MMM dd yyyy HH:mm:ss')) - year) <= 8 THEN 'Mid-Age'
     ELSE 'Old'
  END AS age_category 

  CASE 
      WHEN odometer < 20000 THEN 'Low'
      WHEN odometer BETWEEN 20000 AND 80000 THEN 'Medium'
      ELSE 'High'
   END AS mileage_category,     
FROM  `workspace`.`default`.`car_sales_data`;

SELECT 
      make,
      model,
      SUM(sellingprice) AS revenue
   FROM  `workspace`.`default`.`car_sales_data`
   GROUP BY  make, model
   ORDER BY revenue DESC;
