CREATE TABLE Customer (
    customer_id INTEGER PRIMARY KEY,
    name TEXT
);

CREATE TABLE Category (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT
);

CREATE TABLE Product (
    product_id INTEGER PRIMARY KEY,
    name TEXT,
    category_id INTEGER,
    current_price REAL,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Product_Price_History (
    history_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    price REAL,
    changed_at TEXT,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    status TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Item (
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    price_at_purchase REAL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Payment (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    amount REAL,
    method TEXT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Coupon (
    coupon_id INTEGER PRIMARY KEY,
    discount REAL
);

INSERT INTO Customer VALUES (1, 'Rahul');

INSERT INTO Category VALUES (1, 'Electronics');

INSERT INTO Product VALUES (1, 'Laptop', 1, 50000);
INSERT INTO Product VALUES (2, 'Mouse', 1, 500);

INSERT INTO Product_Price_History VALUES (1, 1, 48000, '2026-01-01');
INSERT INTO Product_Price_History VALUES (2, 1, 50000, '2026-04-01');

INSERT INTO Orders VALUES (1, 1, 'Placed');

INSERT INTO Order_Item VALUES (1, 1, 1, 50000);
INSERT INTO Order_Item VALUES (1, 2, 2, 500);

INSERT INTO Payment VALUES (1, 1, 30000, 'UPI');
INSERT INTO Payment VALUES (2, 1, 20000, 'Card');

INSERT INTO Coupon VALUES (1, 10);

SELECT c.name, o.order_id, o.status
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id;

SELECT c.name, p.name AS product, oi.quantity, oi.price_at_purchase
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id;

SELECT o.order_id, p.method, p.amount
FROM Orders o
JOIN Payment p ON o.order_id = p.order_id;
