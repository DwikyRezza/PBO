-- Sample data untuk testing aplikasi Product Catalog
-- Jalankan script ini melalui DB Browser for SQLite

-- Hapus data lama (opsional)
-- DELETE FROM products;

-- Insert sample products
INSERT INTO products (name, category, price, stock, description) VALUES
('Laptop ASUS ROG', 'Elektronik', 15000000, 5, 'Laptop gaming dengan spesifikasi tinggi, processor Intel i7, RAM 16GB, SSD 512GB'),
('Mouse Logitech MX Master 3', 'Elektronik', 1500000, 25, 'Mouse wireless ergonomis untuk produktivitas tinggi'),
('Keyboard Mechanical Keychron K2', 'Elektronik', 1200000, 15, 'Keyboard mechanical wireless dengan switch Gateron Brown'),
('Monitor LG UltraWide 34"', 'Elektronik', 6500000, 8, 'Monitor ultrawide 34 inch dengan resolusi 3440x1440'),
('Headset Sony WH-1000XM4', 'Elektronik', 4500000, 12, 'Headset wireless dengan noise cancelling terbaik di kelasnya'),
('Webcam Logitech C920', 'Elektronik', 1200000, 30, 'Webcam Full HD 1080p untuk video conference'),
('Microphone Blue Yeti', 'Elektronik', 1800000, 10, 'Microphone USB profesional untuk streaming dan recording'),
('Desk Lamp Xiaomi', 'Furniture', 350000, 40, 'Lampu meja LED dengan brightness dan color temperature adjustment'),
('Standing Desk', 'Furniture', 4500000, 7, 'Meja kerja adjustable standing desk electric'),
('Gaming Chair', 'Furniture', 3200000, 10, 'Kursi gaming ergonomis dengan lumbar support'),
('USB Hub 7 Port', 'Aksesori', 250000, 50, 'USB Hub 3.0 dengan 7 port dan power adapter'),
('Cable Management Set', 'Aksesori', 150000, 60, 'Set lengkap untuk cable management meja kerja'),
('Mousepad Extended', 'Aksesori', 200000, 45, 'Mousepad besar ukuran 80x30cm'),
('Laptop Stand Aluminum', 'Aksesori', 450000, 35, 'Laptop stand aluminum adjustable angle'),
('External SSD Samsung 1TB', 'Elektronik', 2100000, 20, 'SSD eksternal portable dengan kecepatan baca 1050MB/s');

-- Verifikasi data
SELECT COUNT(*) as total_products FROM products;
SELECT category, COUNT(*) as count FROM products GROUP BY category;
