CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    company_or_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(120) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY AUTO_INCREMENT,
    hub_name VARCHAR(100) NOT NULL,
    city VARCHAR(80) NOT NULL,
    address VARCHAR(255)
);

CREATE TABLE couriers (
    courier_id INT PRIMARY KEY AUTO_INCREMENT,
    hub_id INT NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    vehicle_type VARCHAR(30) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_couriers_hub FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY AUTO_INCREMENT,
    tracking_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    destination_hub_id INT NOT NULL,
    courier_id INT,
    receiver_name VARCHAR(150) NOT NULL,
    receiver_phone VARCHAR(20) NOT NULL,
    receiver_address VARCHAR(255) NOT NULL,
    current_status VARCHAR(40) NOT NULL,
    shipping_fee DECIMAL(10, 2) NOT NULL CHECK (shipping_fee >= 0),
    cod_amount DECIMAL(10, 2) DEFAULT 0 CHECK (cod_amount >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMP NULL,
    CONSTRAINT fk_shipments_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_shipments_origin_hub FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
    CONSTRAINT fk_shipments_dest_hub FOREIGN KEY (destination_hub_id) REFERENCES hubs(hub_id),
    CONSTRAINT fk_shipments_courier FOREIGN KEY (courier_id) REFERENCES couriers(courier_id)
);

CREATE TABLE tracking_events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    shipment_id INT NOT NULL,
    hub_id INT,
    status VARCHAR(40) NOT NULL,
    notes TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_events_shipment FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
    CONSTRAINT fk_events_hub FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE cod_payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    shipment_id INT NOT NULL,
    amount_collected DECIMAL(10, 2) NOT NULL CHECK (amount_collected >= 0),
    payment_method VARCHAR(30) NOT NULL,
    settlement_status VARCHAR(40) NOT NULL,
    collected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payments_shipment FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);

CREATE INDEX idx_shipments_customer ON shipments(customer_id);
CREATE INDEX idx_shipments_courier ON shipments(courier_id);
CREATE INDEX idx_shipments_status ON shipments(current_status);
CREATE INDEX idx_events_shipment_time ON tracking_events(shipment_id, event_time);
CREATE INDEX idx_payments_settlement ON cod_payments(settlement_status);
