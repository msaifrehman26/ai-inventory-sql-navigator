CREATE TABLE Categories (
    category_id     NUMBER PRIMARY KEY,
    category_name   VARCHAR2(100) NOT NULL UNIQUE,
    description     VARCHAR2(255)
);

CREATE TABLE Suppliers (
    supplier_id     NUMBER PRIMARY KEY,
    supplier_name   VARCHAR2(100) NOT NULL,
    contact_person  VARCHAR2(100),
    phone           VARCHAR2(20),
    email           VARCHAR2(100),
    address         VARCHAR2(255)
);

CREATE TABLE Warehouses (
    warehouse_id    NUMBER PRIMARY KEY,
    warehouse_name  VARCHAR2(100) NOT NULL UNIQUE,
    location        VARCHAR2(255),
    capacity        NUMBER CHECK (capacity > 0)
);

CREATE TABLE Products (
    product_id      NUMBER PRIMARY KEY,
    product_name    VARCHAR2(100) NOT NULL,
    category_id     NUMBER NOT NULL REFERENCES Categories(category_id),
    supplier_id     NUMBER NOT NULL REFERENCES Suppliers(supplier_id),
    unit_price      NUMBER(10,2) CHECK (unit_price >= 0),
    reorder_level   NUMBER DEFAULT 10,
    description     VARCHAR2(255)
);

CREATE TABLE Inventory (
    inventory_id      NUMBER PRIMARY KEY,
    product_id        NUMBER NOT NULL REFERENCES Products(product_id),
    warehouse_id      NUMBER NOT NULL REFERENCES Warehouses(warehouse_id),
    quantity_on_hand  NUMBER DEFAULT 0 CHECK (quantity_on_hand >= 0),
    last_updated      DATE DEFAULT SYSDATE,
    CONSTRAINT uk_inventory UNIQUE (product_id, warehouse_id)
);

CREATE TABLE Purchase_Orders (
    po_id                   NUMBER PRIMARY KEY,
    supplier_id             NUMBER NOT NULL REFERENCES Suppliers(supplier_id),
    order_date              DATE DEFAULT SYSDATE,
    expected_delivery_date  DATE,
    status                  VARCHAR2(20) DEFAULT 'Pending' 
                            CHECK (status IN ('Pending', 'Received', 'Cancelled'))
);

CREATE TABLE Purchase_Order_Items (
    po_item_id        NUMBER PRIMARY KEY,
    po_id             NUMBER NOT NULL REFERENCES Purchase_Orders(po_id),
    product_id        NUMBER NOT NULL REFERENCES Products(product_id),
    quantity_ordered  NUMBER NOT NULL CHECK (quantity_ordered > 0),
    quantity_received NUMBER DEFAULT 0 CHECK (quantity_received >= 0),
    unit_cost         NUMBER(10,2) CHECK (unit_cost >= 0)
);

CREATE TABLE Sales_Orders (
    so_id             NUMBER PRIMARY KEY,
    customer_name     VARCHAR2(100) NOT NULL,
    order_date        DATE DEFAULT SYSDATE,
    status            VARCHAR2(20) DEFAULT 'Placed' 
                      CHECK (status IN ('Placed', 'Shipped', 'Delivered', 'Cancelled')),
    shipping_address  VARCHAR2(255)
);

CREATE TABLE Sales_Order_Items (
    so_item_id   NUMBER PRIMARY KEY,
    so_id        NUMBER NOT NULL REFERENCES Sales_Orders(so_id),
    product_id   NUMBER NOT NULL REFERENCES Products(product_id),
    quantity     NUMBER NOT NULL CHECK (quantity > 0),
    unit_price   NUMBER(10,2) CHECK (unit_price >= 0)
);

CREATE TABLE Inventory_Transactions (
    transaction_id    NUMBER PRIMARY KEY,
    product_id        NUMBER NOT NULL REFERENCES Products(product_id),
    warehouse_id      NUMBER NOT NULL REFERENCES Warehouses(warehouse_id),
    transaction_type  VARCHAR2(10) CHECK (transaction_type IN ('IN', 'OUT', 'ADJUST')),
    quantity_change   NUMBER NOT NULL,
    reference_id      NUMBER,
    transaction_date  DATE DEFAULT SYSDATE,
    notes             VARCHAR2(255)
);

