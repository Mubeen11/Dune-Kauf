-- Create products table
CREATE TABLE IF NOT EXISTS products (
    id BIGSERIAL PRIMARY KEY,
    brand TEXT NOT NULL,
    category TEXT NOT NULL,
    title TEXT NOT NULL,
    price TEXT NOT NULL,
    image TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Enable Row Level Security
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Create policy to allow public read access
CREATE POLICY "Allow public read access" ON products
    FOR SELECT
    USING (true);

-- Insert product data
INSERT INTO products (id, brand, category, title, price, image) VALUES
(1, 'KY55', 'Audio', 'KY55 Bluetooth Headphones - Black', '$49.99', '/assets/ky55-black.jpg'),
(2, 'KY55', 'Audio', 'KY55 Collection', '$129.99', '/assets/ky55-collection.jpg'),
(3, 'KY55', 'Audio', 'KY55 Box Set', '$149.99', '/assets/ky55-boxes.jpg'),
(4, 'Nomad', 'Tech', 'Base One Max', '$150', '/assets/nomad.png'),
(5, 'Dyson', 'Home', 'Lightcycle Morph', '$649', '/assets/dyson.png'),
(6, 'Leica', 'Lifestyle', 'M6 Analog Camera', '$5,695', '/assets/camera.png'),
(7, 'Sony', 'Tech', 'WH-1000XM5', '$399', '/assets/nomad.png'),
(8, 'Eames', 'Workspace', 'Lounge Chair', '$6,995', '/assets/chair.png'),
(9, 'Fujifilm', 'Lifestyle', 'X100V', '$1,399', '/assets/camera.png');

-- Reset the sequence to continue from the last inserted ID
SELECT setval('products_id_seq', (SELECT MAX(id) FROM products));
