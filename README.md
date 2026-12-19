# Courier & Logistics Database Design

A 3NF relational database design (ERD & Schema) for a courier and logistics system covering merchants, hubs, couriers, shipment tracking history, and Cash-on-Delivery (COD) settlement.

## Core Tables
- `customers`
- `hubs`
- `couriers`
- `shipments`
- `tracking_events`
- `cod_payments`

## ERD Diagram
![ERD Diagram](docs/erd.png)

## SQL Schema
The physical schema is available in [`sql/schema.sql`](sql/schema.sql) and includes:
- Primary & foreign key constraints across all 6 tables.
- Uniqueness rules (`phone`, `email`, `tracking_number`).
- Non-negative checks on `shipping_fee`, `cod_amount`, and `amount_collected`.
- Performance indexes on shipment lookups, tracking timelines, and COD settlement status.
