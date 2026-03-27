-- Database schema for Drug Inventory System

CREATE TABLE suppliers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    contact_info VARCHAR(255),
    address VARCHAR(255),
    UNIQUE (name)
);

CREATE TABLE medicines (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    supplier_id INT,
    price DECIMAL(10, 2),
    quantity INT DEFAULT 0,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id),
    UNIQUE (name)
);

CREATE TABLE purchases (
    id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_id INT,
    purchase_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    quantity INT,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (medicine_id) REFERENCES medicines(id)
);

CREATE TABLE sales (
    id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_id INT,
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    quantity INT,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (medicine_id) REFERENCES medicines(id)
);

CREATE INDEX idx_supplier_name ON suppliers(name);
CREATE INDEX idx_medicine_name ON medicines(name);
CREATE INDEX idx_purchase_date ON purchases(purchase_date);
CREATE INDEX idx_sale_date ON sales(sale_date);