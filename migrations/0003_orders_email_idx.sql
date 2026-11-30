-- Look up orders by customer email.
CREATE INDEX orders_customer_email_idx ON orders (customer_email);
