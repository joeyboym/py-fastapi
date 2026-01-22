-- PostgreSQL version for salesorders table
-- Created from MySQL import

-- Create enum type for payType
CREATE TYPE pay_type AS ENUM ('cash', 'card');

-- Create table structure
CREATE TABLE IF NOT EXISTS salesorders (
  id SERIAL PRIMARY KEY,
  "orderNumber" VARCHAR(30) NOT NULL DEFAULT '',
  "customerID" INTEGER NOT NULL DEFAULT 0,
  "orderDate" TIMESTAMP NOT NULL,
  status INTEGER NOT NULL DEFAULT 0,
  "totalAmount" DOUBLE PRECISION NOT NULL DEFAULT 0,
  "payType" pay_type NOT NULL DEFAULT 'cash'
);

-- Insert sample data
INSERT INTO salesorders ("orderNumber", "customerID", "orderDate", status, "totalAmount", "payType") VALUES
	('77777', 2, '2024-05-31 00:00:00', 3, 6666, 'card');

-- Set sequence to start from 3 (since we inserted id=2 manually)
-- Adjust if needed based on your actual data
SELECT setval('salesorders_id_seq', 3, true);

