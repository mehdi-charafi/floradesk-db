CREATE TABLE category (
id INT  AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE plant (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(150) NOT NULL,
selling_price DECIMAL(10, 2) NOT NULL CHECK (selling_price > 0),
stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
alert_threshold INT NOT NULL DEFAULT 5 CHECK (alert_threshold >=0),
category_id INT NOT NULL,   
FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE RESTRICT
);

CREATE TABLE supplier (
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(150) NOT NULL,
city VARCHAR(100) NOT NULL,
phone VARCHAR(20) NOT NULL
);

CREATE TABLE supplier_plant (
supplier_id INT NOT NULL,
plant_id INT NOT NULL,
purchase_price DECIMAL(10, 2) NOT NULL CHECK (purchase_price > 0),
PRIMARY KEY (supplier_id, plant_id),
FOREIGN KEY (supplier_id) REFERENCES supplier(id),
FOREIGN KEY (plant_id) REFERENCES plant(id)
);

CREATE TABLE customer (
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(150) NOT NULL,
city VARCHAR(100) NOT NULL,
phone VARCHAR(20) NOT NULL,
email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE orders (
id INT PRIMARY KEY AUTO_INCREMENT,
order_date DATE NOT NULL,
status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'delivered', 'cancelled')),
 customer_id INT NOT NULL,
 FOREIGN KEY (customer_id) REFERENCES customer(id)
);

CREATE TABLE order_item (
order_id INT NOT NULL,
plant_id INT NOT NULL,
quantity INT NOT NULL CHECK (quantity >=1),
unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price>0),
PRIMARY KEY (order_id, plant_id) ,
FOREIGN KEY (order_id) REFERENCES orders(id),
FOREIGN KEY (plant_id) REFERENCES plant(id)
)