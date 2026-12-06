USE shopmicro;

ALTER TABLE products
    ADD COLUMN category VARCHAR(100),
    ADD COLUMN image_url VARCHAR(500);

UPDATE products
SET stock = COALESCE(stock, quantity, 0);

UPDATE products
SET category = 'Electronics',
    image_url = 'https://placehold.co/500x350?text=Laptop'
WHERE id = 1;

UPDATE products
SET category = 'Electronics',
    image_url = 'https://placehold.co/500x350?text=Mobile'
WHERE id = 2;

UPDATE products
SET category = 'Accessories',
    image_url = 'https://placehold.co/500x350?text=Headphones'
WHERE id = 3;

INSERT INTO products
(name, description, price, quantity, stock, category, image_url)
VALUES
('Tablet', 'Wi-Fi tablet with stylus support', 22000, 15, 15, 'Mobiles & Tablets', 'https://placehold.co/500x350?text=Tablet'),
('Flagship Smartphone', 'Premium smartphone with triple camera', 74999, 25, 25, 'Mobiles & Tablets', 'https://placehold.co/500x350?text=Flagship+Phone'),
('Laptop 14-inch i5', '16GB RAM, 512GB SSD', 58999, 25, 25, 'Computers & Laptops', 'https://placehold.co/500x350?text=Laptop'),
('Gaming Laptop RTX', 'Gaming laptop with RTX graphics', 98999, 10, 10, 'Computers & Laptops', 'https://placehold.co/500x350?text=Gaming+Laptop'),
('24-inch Full HD Monitor', 'IPS monitor with HDMI', 12000, 20, 20, 'Computers & Laptops', 'https://placehold.co/500x350?text=Monitor'),
('Wi-Fi 6 Router', 'Dual-band wireless router', 3499, 45, 45, 'Computers & Laptops', 'https://placehold.co/500x350?text=Router'),
('Wireless Mechanical Keyboard', 'RGB wireless keyboard', 1500, 30, 30, 'Accessories', 'https://placehold.co/500x350?text=Keyboard'),
('Wireless Optical Mouse', 'Wireless optical mouse', 800, 40, 40, 'Accessories', 'https://placehold.co/500x350?text=Mouse'),
('True Wireless Earbuds', 'Bluetooth earbuds with charging case', 2499, 70, 70, 'Accessories', 'https://placehold.co/500x350?text=Earbuds'),
('Gaming Console', 'Console with 1TB storage', 42000, 8, 8, 'Electronics', 'https://placehold.co/500x350?text=Console'),
('43-inch 4K Smart TV', 'Ultra HD smart television', 28999, 15, 15, 'Electronics', 'https://placehold.co/500x350?text=Smart+TV'),
('Automatic Coffee Maker', 'Programmable coffee maker', 5500, 10, 10, 'Home Appliances', 'https://placehold.co/500x350?text=Coffee+Maker'),
('Air Fryer 4.2L', 'Digital air fryer', 6500, 9, 9, 'Home Appliances', 'https://placehold.co/500x350?text=Air+Fryer'),
('Running Shoes', 'Lightweight running shoes', 3000, 18, 18, 'Fashion', 'https://placehold.co/500x350?text=Shoes'),
('Cotton T-Shirt', 'Premium cotton T-shirt', 799, 35, 35, 'Fashion', 'https://placehold.co/500x350?text=T-Shirt'),
('Electric Kettle 1.5L', 'Stainless steel electric kettle', 999, 60, 60, 'Kitchen', 'https://placehold.co/500x350?text=Kettle'),
('Yoga Mat 6mm', 'Non-slip exercise mat', 899, 60, 60, 'Sports & Fitness', 'https://placehold.co/500x350?text=Yoga+Mat'),
('The DevOps Handbook', 'Book about DevOps practices', 1199, 25, 25, 'Books', 'https://placehold.co/500x350?text=DevOps+Handbook');
