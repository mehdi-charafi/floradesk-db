INSERT INTO category (name) VALUES
('Indoor Plants'),
('Outdoor Plants'),
('Succulents & Cacti'),
('Aromatic Herbs'),
('Fruit Trees'),
('Seasonal Bulbs');

INSERT INTO plant (name, selling_price, stock, alert_threshold, category_id) VALUES
('Monstera Deliciosa', 180.00, 3, 5, 1),     
('Ficus Elastica', 140.00, 12, 4, 1),
('Olive Tree', 250.00, 2, 5, 2),             
('Aloe Vera', 45.00, 20, 6, 3),
('Rosemary', 25.00, 15, 5, 4),
('Rare Bonsai Pine', 600.00, 4, 2, 2),       
('Peace Lily', 95.00, 8, 5, 1),
('Snake Plant', 85.00, 5, 5, 1),             
('Lavender', 35.00, 18, 5, 4),
('Mint', 20.00, 25, 6, 4),
('Echeveria', 40.00, 14, 4, 3),
('Prickly Pear', 55.00, 1, 4, 3),            
('Lemon Tree', 220.00, 9, 4, 5),
('Fig Tree', 210.00, 7, 3, 5),
('Orchid Phalaenopsis', 160.00, 6, 3, 1);     

INSERT INTO supplier (name, city, phone) VALUES
('Atlas Green Supply', 'Safi', '0600112233'),
('Botanica Maroc', 'Casablanca', '0600223344'),
('Souk El Ward Plants', 'Marrakech', '0600334455'),
('Atlantic Nursery Co.', 'Rabat', '0600445566');

INSERT INTO supplier_plant (supplier_id, plant_id, purchase_price) VALUES
(1, 1, 100.00),
(2, 1, 90.00),
(2, 2, 75.00),
(4, 2, 80.00),
(3, 3, 140.00),
(1, 3, 155.00),
(2, 4, 22.00),
(1, 5, 12.00),
(4, 6, 350.00),
(2, 7, 48.00),
(1, 8, 42.00),
(3, 9, 16.00),
(1, 10, 9.00),
(3, 11, 18.00),
(3, 12, 25.00),
(2, 13, 125.00),
(1, 14, 115.00),
(2, 15, 85.00);

INSERT INTO customer (name, city, phone, email) VALUES
('Youssef El Amrani', 'Safi', '0611111111', 'youssef@example.com'),
('Salma Benali', 'Casablanca', '0611222222', 'salma@example.com'),
('Omar Tazi', 'Marrakech', '0611333333', 'omar@example.com'),
('Nadia Mansouri', 'Rabat', '0611444444', 'nadia@example.com'),
('Hicham Berrada', 'Safi', '0611555555', 'hicham@example.com'),
('Imane Chraibi', 'Casablanca', '0611666666', 'imane@example.com'),
('Mehdi Fassi', 'Marrakech', '0611777777', 'mehdi@example.com'),
('Karim Alaoui', 'Rabat', '0611888888', 'karim@example.com');

INSERT INTO orders (order_date, status, customer_id) VALUES
('2026-05-01', 'delivered', 1),
('2026-05-03', 'delivered', 2),
('2026-05-05', 'pending', 1),
('2026-05-07', 'cancelled', 3),
('2026-05-10', 'delivered', 4),
('2026-05-12', 'delivered', 5),
('2026-05-14', 'pending', 6),
('2026-05-16', 'delivered', 2),
('2026-05-18', 'cancelled', 7),
('2026-05-20', 'delivered', 1);

INSERT INTO order_item (order_id, plant_id, quantity, unit_price) VALUES
(1, 1, 2, 180.00),
(1, 4, 3, 45.00),
(2, 2, 1, 140.00),
(2, 7, 2, 95.00),
(3, 3, 1, 250.00),
(4, 5, 2, 25.00),
(5, 13, 1, 220.00),
(5, 9, 3, 35.00),
(6, 1, 1, 185.00),
(6, 10, 4, 20.00),
(7, 8, 2, 85.00),
(8, 14, 2, 210.00),
(8, 11, 3, 40.00),
(9, 12, 1, 55.00),
(10, 4, 4, 45.00),
(10, 2, 1, 145.00);