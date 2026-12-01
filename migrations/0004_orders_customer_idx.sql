-- Speed up lookups of a customer's orders by date.
CREATE INDEX orders_customer_created_idx ON orders (customer_id, created_at);
