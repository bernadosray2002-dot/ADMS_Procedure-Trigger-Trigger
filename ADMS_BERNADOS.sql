-- CREATE TABLE customers (
-- Customer_id SERIAL PRIMARY KEY,
-- name VARCHAR,
-- customer_address VARCHAR (50)
-- );



-- CREATE TABLE customers_logs (
-- custlog_id SERIAL PRIMARY KEY,
-- action_time TIMESTAMP DEFAULT now(),
-- action TEXT,
-- customers_name VARCHAR
-- );

CREATE OR REPLACE PROCEDURE chuy (
Tao_id INT,
Tao_Ngalan VARCHAR,
Tao_Adris VARCHAR
)

LANGUAGE PLPGSQL
AS $$
	
BEGIN 
	INSERT INTO customers (Customer_id, name, customer_address) VALUES (Tao_id, Tao_Ngalan, Tao_Adris);
	
END;
$$;

CALL chuy (1, 'Ray', 'Gusa');
CALL chuy(2, 'Badi', 'Bugo');
CALL chuy(3, 'Rogin', 'Lapasan');


-- CREATE OR REPLACE FUNCTION customer_log_shingshing()
-- RETURNS TRIGGER 
-- LANGUAGE PLPGSQL
-- AS $$
-- BEGIN 
-- 	INSERT INTO customers_logs(action, customers_name) VALUES ('INSERT', NEW.name);
-- 	RETURN NEW;
-- END; 
-- $$;

-- CREATE TRIGGER human_tanan
-- AFTER INSERT ON customers
-- FOR EACH ROW 
-- EXECUTE FUNCTION customer_log_shingshing();

-- INSERT INTO customers(name, customer_address)
-- VALUES ('Ray', 'Gusa');


-- SELECT * FROM  customers_logs
-- SELECT * FROM customers



