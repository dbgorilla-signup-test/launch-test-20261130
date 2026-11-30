-- Add a status to orders and look orders up by customer.
ALTER TABLE orders ADD COLUMN status text NOT NULL DEFAULT 'new';
CREATE INDEX orders_customer_id_idx ON orders (customer_id);
UPDATE orders SET status = 'shipped' WHERE shipped_at IS NOT NULL;
