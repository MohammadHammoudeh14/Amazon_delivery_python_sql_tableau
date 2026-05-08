/*
 *  This script focuses on data processing and schema modification. By leveraging ALTER TABLE
 to drop redundant columns, it prepares the necessary datasets for targeted business analysis and insights."
 */

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'amazon_delivery';

ALTER TABLE amazon_delivery 
DROP COLUMN hour,
DROP COLUMN agent_age;

ALTER TABLE amazon_delivery 
ALTER COLUMN preparation_time TYPE NUMERIC(10,2);

ALTER TABLE amazon_delivery 
ALTER COLUMN total_order_duration TYPE NUMERIC(10,2);

ALTER TABLE amazon_delivery 
    ALTER COLUMN pickup_time TYPE TIME USING pickup_time::TIME,
    ALTER COLUMN order_time TYPE TIME USING order_time::TIME;

