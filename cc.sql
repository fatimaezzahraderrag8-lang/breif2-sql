CREATE TABLE region (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL,
    country VARCHAR(30) NOT NULL DEFAULT 'Unknown',
    city VARCHAR(20) NOT NULL DEFAULT 'Unknown',
    state VARCHAR(30) NOT NULL DEFAULT 'Unknown'
);

CREATE TABLE category (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    sub_category_name VARCHAR(100)
);
CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255),
    sub_category VARCHAR(100),
    sales NUMERIC(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);
CREATE TABLE customer (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    region_id INT,
    FOREIGN KEY (region_id) REFERENCES region(region_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(30),
    customer_id VARCHAR(20),
    product_id INT,
    amount NUMERIC(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);