CREATE DATABASE IF NOT EXISTS velvet_timepieces;
USE velvet_timepieces;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    image VARCHAR(255) DEFAULT NULL
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    slug VARCHAR(200) UNIQUE NOT NULL,
    description TEXT,
    specifications TEXT,
    price DECIMAL(10,2) NOT NULL,
    brand VARCHAR(100),
    category_id INT,
    image VARCHAR(255) DEFAULT NULL,
    images TEXT DEFAULT NULL,
    featured BOOLEAN DEFAULT FALSE,
    best_seller BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT DEFAULT NULL,
    session_id VARCHAR(255) DEFAULT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE wishlist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT DEFAULT NULL,
    session_id VARCHAR(255) DEFAULT NULL,
    product_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT DEFAULT NULL,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) DEFAULT NULL,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    zip VARCHAR(20) DEFAULT NULL,
    total DECIMAL(10,2) NOT NULL,
    status ENUM('pending','confirmed','shipped','delivered','cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE newsletter (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, password, role) VALUES
('admin', 'admin@velvettimepieces.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

INSERT INTO categories (name, slug, image) VALUES
('Luxury', 'luxury', 'https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800'),
('Sport', 'sport', 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800'),
('Classic', 'classic', 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800'),
('Smart', 'smart', 'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?w=800');

INSERT INTO products (name, slug, description, specifications, price, brand, category_id, image, images, featured, best_seller) VALUES
('Royal Oak Chronograph', 'royal-oak-chronograph', 'A masterpiece of haute horlogerie featuring a self-winding chronograph movement with date display. The iconic octagonal bezel and "Tapisserie" dial pattern define luxury watchmaking.', 'Movement: Self-winding chronograph\nCase: 41mm stainless steel\nWater resistance: 50m\nPower reserve: 70 hours\nCrystal: Sapphire', 28500.00, 'Audemars Piguet', 1, 'https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800', '["https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800","https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800"]', TRUE, TRUE),

('Daytona Cosmograph', 'daytona-cosmograph', 'The ultimate racing chronograph with tachymeter bezel and high-performance movement. Designed for those who live life at full speed.', 'Movement: Automatic chronograph\nCase: 40mm Oystersteel\nWater resistance: 100m\nPower reserve: 72 hours\nCrystal: Scratch-resistant sapphire', 24500.00, 'Rolex', 1, 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800', '["https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800","https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800"]', TRUE, TRUE),

('Nautilus Perpetual', 'nautilus-perpetual', 'An icon of luxury sports watches featuring a perpetual calendar and moon phase complication. Elegance redefined.', 'Movement: Ultra-thin self-winding\nCase: 40mm rose gold\nWater resistance: 60m\nPower reserve: 45 hours\nCrystal: Sapphire', 62500.00, 'Patek Philippe', 1, 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800', '["https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800","https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800"]', TRUE, TRUE),

('Submariner Date', 'submariner-date', 'The benchmark for divers watches since 1953. Unidirectional rotatable bezel and luminescent markers for exceptional underwater legibility.', 'Movement: Perpetual automatic\nCase: 41mm Oystersteel\nWater resistance: 300m\nPower reserve: 70 hours\nCrystal: Scratch-resistant sapphire', 10500.00, 'Rolex', 2, 'https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800', NULL, FALSE, TRUE),

('Speedmaster Moonwatch', 'speedmaster-moonwatch', 'The first watch worn on the moon. Legendary manual-winding chronograph with hesalite crystal and stainless steel bracelet.', 'Movement: Manual-winding chronograph\nCase: 42mm stainless steel\nWater resistance: 50m\nPower reserve: 48 hours\nCrystal: Hesalite', 7500.00, 'Omega', 2, 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800', NULL, TRUE, TRUE),

('Carrera Calibre 16', 'carrera-calibre-16', 'Inspired by the thrill of motor racing. The Carrera collection combines precision engineering with sporty sophistication.', 'Movement: Automatic chronograph\nCase: 41mm stainless steel\nWater resistance: 100m\nPower reserve: 42 hours\nCrystal: Sapphire', 5200.00, 'TAG Heuer', 2, 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800', NULL, FALSE, TRUE),

('Calatrava 5227', 'calatrava-5227', 'The essence of classic elegance. A timeless dress watch with officer-style caseback and clean, sophisticated dial.', 'Movement: Self-winding\nCase: 39mm yellow gold\nWater resistance: 30m\nPower reserve: 48 hours\nCrystal: Sapphire', 34000.00, 'Patek Philippe', 3, 'https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800', NULL, TRUE, FALSE),

('Reverso Classic', 'reverso-classic', 'The iconic reversible watch, originally designed for polo players. Art Deco inspiration meets modern craftsmanship.', 'Movement: Manual-winding\nCase: 27.5 x 45.6mm stainless steel\nWater resistance: 30m\nPower reserve: 42 hours\nCrystal: Sapphire', 7800.00, 'Jaeger-LeCoultre', 3, 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=800', NULL, TRUE, FALSE),

('Tank Louis Cartier', 'tank-louis-cartier', 'A design icon since 1917. The Tank watch exemplifies Cartier\'s visionary spirit with its clean lines and refined proportions.', 'Movement: Quartz\nCase: 33.7 x 25.5mm rose gold\nWater resistance: 30m\nCrystal: Sapphire', 8900.00, 'Cartier', 3, 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=800', NULL, FALSE, FALSE),

('Apple Watch Ultra 2', 'apple-watch-ultra-2', 'The most rugged and capable Apple Watch ever. 49mm titanium case, precision dual-frequency GPS, and up to 36 hours of battery life.', 'Display: 49mm Always-On Retina LTPO OLED\nChip: S9 SiP\nWater resistance: WR100, EN13319\nBattery: Up to 36 hours\nConnectivity: LTE, Bluetooth 5.3, Wi-Fi', 799.00, 'Apple', 4, 'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?w=800', NULL, TRUE, TRUE),

('Galaxy Watch 6 Classic', 'galaxy-watch-6-classic', 'Premium smartwatch with rotating physical bezel, sapphire crystal, and comprehensive health tracking features.', 'Display: 47mm Super AMOLED\nChip: Exynos W930\nWater resistance: 5ATM + IP68\nBattery: Up to 40 hours\nConnectivity: LTE, Bluetooth 5.3, Wi-Fi', 449.00, 'Samsung', 4, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800', NULL, FALSE, TRUE),

('Garmin Epix Pro Gen 2', 'garmin-epix-pro-gen-2', 'Premium multisport GPS smartwatch with AMOLED display, advanced mapping, and up to 31 days of battery life in smartwatch mode.', 'Display: 42mm AMOLED\nWater resistance: 10ATM\nBattery: Up to 31 days smartwatch\nGPS: Multi-band GNSS\nStorage: 32GB', 1099.00, 'Garmin', 4, 'https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=800', NULL, TRUE, FALSE);
