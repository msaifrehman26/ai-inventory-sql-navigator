-- Sample data (all names are made up). Run once, after Inventory.sql.

-- Categories
INSERT INTO Categories (category_id, category_name, description) VALUES (1, 'Electronics', 'Computers and accessories');
INSERT INTO Categories (category_id, category_name, description) VALUES (2, 'Office Supplies', 'Daily office items');
INSERT INTO Categories (category_id, category_name, description) VALUES (3, 'Furniture', 'Desks, chairs and storage');
INSERT INTO Categories (category_id, category_name, description) VALUES (4, 'Networking', 'Network equipment');

-- Suppliers
INSERT INTO Suppliers (supplier_id, supplier_name, contact_person, phone, email, address) VALUES (1, 'Sample Tech Ltd', 'Ali Demir', '555-0101', 'sales@sampletech.example', 'Ankara');
INSERT INTO Suppliers (supplier_id, supplier_name, contact_person, phone, email, address) VALUES (2, 'Demo Office Co', 'Sara Khan', '555-0102', 'orders@demooffice.example', 'Istanbul');
INSERT INTO Suppliers (supplier_id, supplier_name, contact_person, phone, email, address) VALUES (3, 'Example Furniture', 'John Smith', '555-0103', 'info@examplefurniture.example', 'Izmir');
INSERT INTO Suppliers (supplier_id, supplier_name, contact_person, phone, email, address) VALUES (4, 'Test Networks', 'Maria Lopez', '555-0104', 'hello@testnetworks.example', 'Bursa');

-- Warehouses
INSERT INTO Warehouses (warehouse_id, warehouse_name, location, capacity) VALUES (1, 'Central Warehouse', 'Ankara', 5000);
INSERT INTO Warehouses (warehouse_id, warehouse_name, location, capacity) VALUES (2, 'West Warehouse', 'Izmir', 3000);
INSERT INTO Warehouses (warehouse_id, warehouse_name, location, capacity) VALUES (3, 'North Warehouse', 'Istanbul', 4000);

-- Products
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (1, 'Laptop 14 inch', 1, 1, 750, 10);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (2, 'Wireless Mouse', 1, 1, 18.5, 30);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (3, 'Mechanical Keyboard', 1, 1, 55, 20);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (4, '24 inch Monitor', 1, 1, 140, 15);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (5, 'A4 Paper Box', 2, 2, 25, 40);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (6, 'Ballpoint Pens Pack', 2, 2, 6, 50);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (7, 'Stapler', 2, 2, 8.75, 15);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (8, 'Office Chair', 3, 3, 120, 10);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (9, 'Standing Desk', 3, 3, 310, 5);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (10, 'Filing Cabinet', 3, 3, 95, 8);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (11, 'WiFi Router', 4, 4, 85, 12);
INSERT INTO Products (product_id, product_name, category_id, supplier_id, unit_price, reorder_level) VALUES (12, 'Network Switch 8 Port', 4, 4, 40, 10);

-- Inventory
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (1, 1, 1, 25);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (2, 1, 3, 12);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (3, 2, 1, 80);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (4, 2, 2, 45);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (5, 3, 1, 14);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (6, 4, 1, 30);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (7, 4, 2, 9);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (8, 5, 2, 120);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (9, 5, 3, 60);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (10, 6, 2, 200);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (11, 7, 2, 6);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (12, 8, 3, 22);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (13, 9, 3, 3);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (14, 10, 2, 18);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (15, 11, 1, 7);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (16, 11, 3, 16);
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, quantity_on_hand) VALUES (17, 12, 1, 35);

-- Purchase_Orders
INSERT INTO Purchase_Orders (po_id, supplier_id, order_date, expected_delivery_date, status) VALUES (1, 1, SYSDATE - 40, SYSDATE - 30, 'Received');
INSERT INTO Purchase_Orders (po_id, supplier_id, order_date, expected_delivery_date, status) VALUES (2, 2, SYSDATE - 25, SYSDATE - 18, 'Received');
INSERT INTO Purchase_Orders (po_id, supplier_id, order_date, expected_delivery_date, status) VALUES (3, 3, SYSDATE - 5, SYSDATE + 7, 'Pending');
INSERT INTO Purchase_Orders (po_id, supplier_id, order_date, expected_delivery_date, status) VALUES (4, 4, SYSDATE - 3, SYSDATE + 5, 'Pending');
INSERT INTO Purchase_Orders (po_id, supplier_id, order_date, expected_delivery_date, status) VALUES (5, 1, SYSDATE - 20, SYSDATE - 12, 'Cancelled');

-- Purchase_Order_Items
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (1, 1, 1, 10, 10, 525.0);
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (2, 1, 2, 50, 50, 12.95);
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (3, 2, 5, 60, 60, 17.5);
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (4, 2, 6, 100, 100, 4.2);
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (5, 3, 9, 10, 0, 217.0);
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (6, 4, 11, 20, 0, 59.5);
INSERT INTO Purchase_Order_Items (po_item_id, po_id, product_id, quantity_ordered, quantity_received, unit_cost) VALUES (7, 5, 3, 25, 0, 38.5);

-- Sales_Orders
INSERT INTO Sales_Orders (so_id, customer_name, order_date, status, shipping_address) VALUES (1, 'Blue Sky School', SYSDATE - 28, 'Delivered', 'Ankara');
INSERT INTO Sales_Orders (so_id, customer_name, order_date, status, shipping_address) VALUES (2, 'Green Leaf Cafe', SYSDATE - 15, 'Delivered', 'Izmir');
INSERT INTO Sales_Orders (so_id, customer_name, order_date, status, shipping_address) VALUES (3, 'River Clinic', SYSDATE - 6, 'Shipped', 'Istanbul');
INSERT INTO Sales_Orders (so_id, customer_name, order_date, status, shipping_address) VALUES (4, 'Hill Library', SYSDATE - 2, 'Placed', 'Bursa');
INSERT INTO Sales_Orders (so_id, customer_name, order_date, status, shipping_address) VALUES (5, 'Sun Studio', SYSDATE - 10, 'Cancelled', 'Ankara');
INSERT INTO Sales_Orders (so_id, customer_name, order_date, status, shipping_address) VALUES (6, 'Blue Sky School', SYSDATE - 1, 'Placed', 'Ankara');

-- Sales_Order_Items
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 5, 750);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (2, 1, 2, 20, 18.5);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (3, 2, 5, 10, 25);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (4, 2, 7, 4, 8.75);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (5, 3, 8, 6, 120);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (6, 3, 11, 4, 85);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (7, 4, 4, 3, 140);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (8, 4, 12, 2, 40);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (9, 5, 3, 5, 55);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (10, 6, 2, 10, 18.5);
INSERT INTO Sales_Order_Items (so_item_id, so_id, product_id, quantity, unit_price) VALUES (11, 6, 3, 4, 55);

-- Inventory_Transactions
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (1, 1, 1, 'ADJUST', 20, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (2, 1, 3, 'ADJUST', 12, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (3, 2, 1, 'ADJUST', 50, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (4, 2, 2, 'ADJUST', 45, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (5, 3, 1, 'ADJUST', 14, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (6, 4, 1, 'ADJUST', 30, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (7, 4, 2, 'ADJUST', 9, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (8, 5, 2, 'ADJUST', 70, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (9, 5, 3, 'ADJUST', 60, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (10, 6, 2, 'ADJUST', 100, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (11, 7, 2, 'ADJUST', 10, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (12, 8, 3, 'ADJUST', 28, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (13, 9, 3, 'ADJUST', 3, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (14, 10, 2, 'ADJUST', 18, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (15, 11, 1, 'ADJUST', 7, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (16, 11, 3, 'ADJUST', 20, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (17, 12, 1, 'ADJUST', 35, NULL, SYSDATE - 60, 'Opening stock');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (18, 1, 1, 'IN', 10, 1, SYSDATE - 30, 'Purchase received');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (19, 2, 1, 'IN', 50, 1, SYSDATE - 30, 'Purchase received');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (20, 5, 2, 'IN', 60, 2, SYSDATE - 18, 'Purchase received');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (21, 6, 2, 'IN', 100, 2, SYSDATE - 18, 'Purchase received');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (22, 1, 1, 'OUT', -5, 1, SYSDATE - 27, 'Sales order shipped');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (23, 2, 1, 'OUT', -20, 1, SYSDATE - 27, 'Sales order shipped');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (24, 5, 2, 'OUT', -10, 2, SYSDATE - 14, 'Sales order shipped');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (25, 7, 2, 'OUT', -4, 2, SYSDATE - 14, 'Sales order shipped');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (26, 8, 3, 'OUT', -6, 3, SYSDATE - 5, 'Sales order shipped');
INSERT INTO Inventory_Transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_change, reference_id, transaction_date, notes) VALUES (27, 11, 3, 'OUT', -4, 3, SYSDATE - 5, 'Sales order shipped');

COMMIT;
