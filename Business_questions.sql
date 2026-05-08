/*
This script aims to analyze company data to answer a set of vital performance-related questions.
 and to analyze the data relationships to extract key indicators that support data-driven decision-making."
*/

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'amazon_delivery';

-- The Preparation Lag: Which category of items has the highest preparation_time relative to the total_order_duration?
-- Are we spending too much time "picking and packing" certain goods?

SELECT category, 
       ROUND(AVG(preparation_time), 2) AS avg_prep_time,
       ROUND(AVG(total_order_duration), 2) AS avg_total_duration,
       ROUND(
        (AVG(preparation_time) / NULLIF(AVG(total_order_duration), 0)) * 100, 
        2
       ) AS prep_time_percentage
FROM amazon_delivery
GROUP BY category
ORDER BY prep_time_percentage DESC;

-- The Handover Delay: What is the average delta between order_time and pickup_time? Does this delay increase during specific time_slots?
SELECT time_slot,
       ROUND(AVG(EXTRACT(EPOCH FROM (pickup_time - order_time)) / 60)::numeric,2) AS avg_handover_delay_minutes,
       COUNT(*) AS total_orders
FROM amazon_delivery
GROUP BY time_slot
ORDER BY avg_handover_delay_minutes DESC;

-- The Efficiency Matrix: How do weather and traffic conditions quantitatively impact the delivery_time across different areas?
-- Which factor is the bigger "delivery killer"?

SELECT weather,
       traffic, 
       ROUND(AVG(total_order_duration)::numeric,2) AS avg_total_duration, 
       COUNT(*) AS volume,
       RANK() OVER(ORDER BY (AVG(total_order_duration)::numeric) DESC) AS imapct_rank
FROM amazon_delivery
GROUP BY weather, traffic 
ORDER BY avg_total_duration DESC;

--Vehicle Performance: Is there a specific vehicle type that performs significantly better or worse in high traffic scenarios or long distance_km?
SELECT vehicle,
       traffic AS traffic_intensity,
       CASE 
       	   WHEN distance_km > 10 THEN 'Long Distance'
       	   ELSE 'Short Distance'
           END AS distance_range,
       ROUND(AVG(total_order_duration)::numeric,2) AS avg_total_duration, 
        COUNT(*) AS total_orders
FROM amazon_delivery
GROUP BY vehicle,traffic,distance_range
ORDER BY traffic_intensity ,avg_total_duration ASC;

-- Rating vs. Reality: Is there a direct correlation between total_order_duration and agent_rating?
-- At what exact minute-mark does a customer typically start dropping their rating?

SELECT (FLOOR(total_order_duration / 10) * 10) AS minute_bucket,
        ROUND(AVG(agent_rating)::numeric,2) AS avg_agent_rating, 
        COUNT(*) AS total_orders
FROM amazon_delivery 
WHERE agent_rating IS NOT NULL 
GROUP BY minute_bucket
ORDER BY minute_bucket;
        
-- The Distance Paradox: Are we seeing higher delivery_times in certain areas despite low distance_km? 
--(This could indicate poor routing or difficult drop-off locations).

SELECT drop_latitude,
       drop_longitude,
       ROUND(AVG(distance_km)::numeric,2) AS avg_distance,
       ROUND(AVG(total_order_duration)::numeric,2) AS avg_total_duration,
       ROUND(AVG(total_order_duration /NULLIF(distance_km,0))::numeric,2) AS min_per_km,
       COUNT(*) AS total_orders
FROM amazon_delivery 
GROUP BY 1,2
HAVING COUNT(*) > 50 
ORDER BY min_per_km DESC;

-- Demographic Expectations: Does the age_group of the customer affect the agent_rating?
-- Do certain age groups have a lower tolerance for delays during specific time_slots?

SELECT age_group,
       time_slot,
       ROUND(AVG(agent_rating)::numeric,2) AS avg_agent_rating,
       ROUND(AVG(total_order_duration)::numeric,2) AS avg_total_duration,
       COUNT(*) AS total_orders
FROM amazon_delivery 
GROUP BY age_group, time_slot
ORDER BY age_group, avg_agent_rating DESC; 
       




