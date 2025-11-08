-- User
INSERT INTO User (user_id, username, password, name) VALUES
(1001, 'manager_mike', 'pass123', 'Mike Jordan'),
(1002, 'manager_sara', 'pass456', 'Sara Lee'),
(1003, 'manager_emily', 'pass789', 'Emily Stone'),
(1004, 'customer_john', 'cust123', 'John Snow'),
(1005, 'customer_arya', 'cust456', 'Arya Stark'),
(1006, 'customer_sansa', 'cust789', 'Sansa Stark'),
(1007, 'customer_bran', 'cust000', 'Bran Stark'),
(1008, 'customer_rob', 'cust111', 'Rob Stark');

-- Customer
INSERT INTO Customer (customer_id, user_id) VALUES
(2001, 1004), (2002, 1005), (2003, 1006), (2004, 1007), (2005, 1008);

-- Manager
INSERT INTO Manager (manager_id, user_id) VALUES
(3001, 1001), (3002, 1002), (3003, 1003);

-- Phone_Number
INSERT INTO Phone_Number (number, country_code, user_id) VALUES
('5551231', '+90', 1001), ('5551232', '+90', 1002), ('5551233', '+90', 1003),
('5554561', '+90', 1004), ('5554562', '+90', 1005), ('5554563', '+90', 1006),
('5554564', '+90', 1007), ('5554565', '+90', 1008);

-- Address
INSERT INTO Address (street, city, postal_code, user_id) VALUES
('10 Manager Road', 'City A', '4001', 1001),
('11 Manager Lane', 'City A', '4002', 1002),
('12 Manager Street', 'City A', '4003', 1003),
('100 Customer Ave', 'City A', '4004', 1004),
('101 Customer Blvd', 'City A', '4005', 1005);

-- Restaurant
INSERT INTO Restaurant (restaurant_id, name, adress, cuisine_type, manager_id) VALUES
(5001, 'Mike’s Pizza', '1 Pasta Blvd', 'Italian', 3001),
(5002, 'Sara’s Curry', '2 Spice Street', 'Indian', 3002),
(5003, 'Emily’s Sushi', '3 Sushi Street', 'Japanese', 3003),
(5004, 'Mike’s Burgers', '4 Burger Road', 'American', 3001),
(5005, 'Sara’s Greens', '5 Green Lane', 'Vegetarian', 3002);

-- Keyword
INSERT INTO Keyword (keyword_id, key_text, manager_id, restaurant_id) VALUES
(9001, 'pizza', 3001, 5001), (9002, 'italian', 3001, 5001),
(9003, 'spicy', 3002, 5002), (9004, 'sushi', 3003, 5003),
(9005, 'burger', 3001, 5004), (9006, 'vegan', 3002, 5005);

-- MenuItem
INSERT INTO MenuItem (item_id, name, description, price, image, dis_percentage, dis_end_date, restaurant_id) VALUES
(6001, 'Margherita Pizza', 'Classic tomato and cheese pizza.', 13.40, 'pizza1.jpg', 19.62, '2025-04-25', 5001),
(6002, 'Pepperoni Pizza', 'Spicy pepperoni and cheese.', 14.13, 'pizza2.jpg', 10.29, '2025-04-16', 5001),
(6003, 'Chicken Biryani', 'Aromatic spicy rice with chicken.', 9.90, 'biryani.jpg', 19.04, '2025-05-02', 5002),
(6004, 'Vegetable Curry', 'Seasonal vegetables in curry.', 14.31, 'curry.jpg', 15.38, '2025-05-04', 5002),
(6005, 'Salmon Roll', 'Fresh salmon sushi roll.', 15.58, 'salmon.jpg', NULL, '2025-04-26', 5003),
(6006, 'Tuna Roll', 'Classic tuna sushi.', 10.31, 'tuna.jpg', NULL, '2025-04-23', 5003),
(6007, 'Beef Burger', 'Juicy grilled beef burger.', 12.94, 'burger1.jpg', NULL, '2025-05-10', 5004),
(6008, 'Chicken Burger', 'Crispy chicken burger.', 11.32, 'burger2.jpg', NULL, '2025-05-05', 5004),
(6009, 'Vegan Salad', 'Fresh greens and avocado.', 14.40, 'salad1.jpg', 16.81, '2025-04-27', 5005),
(6010, 'Quinoa Bowl', 'Healthy quinoa with veggies.', 12.64, 'quinoa.jpg', 18.11, '2025-04-16', 5005),
(6011, 'Garlic Bread', 'Toasted garlic bread.', 10.68, 'bread.jpg', 10.37, '2025-04-23', 5001),
(6012, 'Paneer Tikka', 'Grilled paneer cubes.', 8.62, 'paneer.jpg', NULL, '2025-04-20', 5002),
(6013, 'Shrimp Roll', 'Shrimp sushi roll.', 15.86, 'shrimp.jpg', NULL, '2025-05-09', 5003),
(6014, 'Double Cheeseburger', 'Extra cheese & beef.', 12.55, 'cheese.jpg', NULL, '2025-04-19', 5004),
(6015, 'Tofu Salad', 'Tofu & greens.', 14.18, 'tofu.jpg', 10.99, '2025-05-06', 5005);

-- Cart (10 adet, farklı müşterilerden)
INSERT INTO Cart (cart_id, customer_id, restaurant_id, quantity, status, timestamp, item_id) VALUES
(7001, 2001, 5001, 1, 'Preparing', NOW(), 6001),
(7002, 2002, 5002, 2, 'Accepted', NOW(), 6003),
(7003, 2003, 5003, 3, 'Preparing', NOW(), 6005),
(7004, 2004, 5004, 2, 'Sent', NOW(), 6007),
(7005, 2005, 5005, 2, 'Delivered', NOW(), 6009),
(7006, 2001, 5001, 2, 'Preparing', NOW(), 6011),
(7007, 2002, 5002, 2, 'Accepted', NOW(), 6004),
(7008, 2003, 5003, 2, 'Sent', NOW(), 6006),
(7009, 2004, 5004, 2, 'Preparing', NOW(), 6008),
(7010, 2005, 5005, 2, 'Delivered', NOW(), 6010);

INSERT INTO Rating (rating_id, rate, comment, customer_id, restaurant_id, cart_id) VALUES
-- Mike’s Pizza
(8001, 5, 'Great taste!', 2001, 5001, 7001),
(8002, 4, 'Nice crust.', 2002, 5001, 7006),
(8003, 5, 'Perfect pizza.', 2003, 5001, 7001),
(8004, 5, 'Loved it.', 2004, 5001, 7001),
(8005, 4, 'Will order again.', 2005, 5001, 7006),
(8006, 5, 'Delicious.', 2001, 5001, 7001),
(8007, 4, 'Good service.', 2002, 5001, 7006),
(8008, 5, 'Amazing.', 2003, 5001, 7001),
(8009, 5, 'Very good.', 2004, 5001, 7001),
(8010, 4, 'Satisfied.', 2005, 5001, 7006),

-- Sara’s Curry
(8011, 5, 'Tasty biryani!', 2001, 5002, 7002),
(8012, 5, 'Great spices.', 2002, 5002, 7002),
(8013, 4, 'Too spicy.', 2003, 5002, 7007),
(8014, 3, 'Average.', 2004, 5002, 7007),
(8015, 5, 'Superb.', 2005, 5002, 7002),
(8016, 4, 'Hot and fresh.', 2001, 5002, 7002),
(8017, 5, 'Loved it.', 2002, 5002, 7007),
(8018, 5, 'Authentic taste.', 2003, 5002, 7002),
(8019, 4, 'Good curry.', 2004, 5002, 7007),
(8020, 5, 'Amazing dish.', 2005, 5002, 7002)