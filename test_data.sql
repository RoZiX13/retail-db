-- ==========================================================
-- 1. СПРАВОЧНИКИ И ГЕОГРАФИЯ
-- ==========================================================

-- country
INSERT INTO country (country_id, name, code) VALUES
(1, 'Россия', 'RUS'),
(2, 'США', 'USA'),
(3, 'Китай', 'CHN'),
(4, 'Германия', 'DEU');

-- city
INSERT INTO city (city_id, name, country_id) VALUES
(1, 'Москва', 1),
(2, 'Санкт-Петербург', 1),
(3, 'Новосибирск', 1),
(4, 'New York', 2),
(5, 'Los Angeles', 2),
(6, 'Пекин', 3),
(7, 'Берлин', 4);

-- category
INSERT INTO category (category_id, name, parent_id, is_active) VALUES
(1, 'Электроника', NULL, true),
(2, 'Смартфоны', 1, true),
(3, 'Ноутбуки', 1, true),
(4, 'Аксессуары', 1, true),
(5, 'Бытовая техника', NULL, true),
(6, 'Холодильники', 5, true),
(7, 'Пылесосы', 5, true);

-- unit
INSERT INTO unit (unit_id, full_name, short_name) VALUES
(1, 'Штука', 'шт'),
(2, 'Килограмм', 'кг'),
(3, 'Литр', 'л'),
(4, 'Метр', 'м'),
(5, 'Комплект', 'компл');

-- position
INSERT INTO position (position_id, name) VALUES
(1, 'Продавец-консультант'),
(2, 'Кассир'),
(3, 'Управляющий магазином'),
(4, 'Кладовщик'),
(5, 'Старший кладовщик'),
(6, 'Менеджер по закупкам');

-- ==========================================================
-- 2. КОММЕРЧЕСКИЕ СУЩНОСТИ
-- ==========================================================

-- brand
INSERT INTO brand (brand_id, name, country_id, is_active) VALUES
(1, 'Samsung', 3, true),
(2, 'Apple', 2, true),
(3, 'LG', 3, true),
(4, 'Bosch', 4, true),
(5, 'Xiaomi', 3, true);

-- shop
INSERT INTO shop (shop_id, name, address, city_id, is_active) VALUES
(1, 'Эльдорадо Тверская', 'ул. Тверская, д.15', 1, true),
(2, 'М.Видео Невский', 'Невский пр., д.88', 2, true),
(3, 'DNS Юность', 'ул. Юности, д.10', 3, true);

-- warehouse
INSERT INTO warehouse (warehouse_id, name, address, city_id, is_active) VALUES
(1, 'Склад Москва-Юг', 'Варшавское ш., 18км', 1, true),
(2, 'Склад СПб-Север', 'пр. Энтузиастов, 34', 2, true),
(3, 'Склад Новосибирск', 'ул. Петухова, 77', 3, true);

-- supplier
INSERT INTO supplier (supplier_id, name, inn, kpp, contact_person, phone, email, city_id, address, is_active) VALUES
(1, 'ООО "Техноимпорт"', '770123456789', '770101001', 'Иванов Иван', '+74951234567', 'info@techno.ru', 1, 'г. Москва, ул. Ленинская, 10', true),
(2, 'ЗАО "Электрон-Трейд"', '780112345678', '780101002', 'Петров Петр', '+78123456789', 'sales@eltrade.ru', 2, 'г. Санкт-Петербург, Лиговский пр., 123', true),
(3, 'ООО "Глобал Тек"', '540212345678', '540201003', 'Сидоров Алексей', '+73831234567', 'contact@globaltek.ru', 3, 'г. Новосибирск, ул. Станционная, 5', true);

-- customer
INSERT INTO customer (customer_id, first_name, patronymic, last_name, phone, email, city_id, address, is_active) VALUES
(1, 'Алексей', 'Владимирович', 'Смирнов', '+79161234567', 'alex@mail.ru', 1, 'г. Москва, ул. Арбат, 5', true),
(2, 'Елена', 'Петровна', 'Кузнецова', '+79221234567', 'elena@yandex.ru', 2, 'г. Санкт-Петербург, ул. Садовая, 12', true),
(3, 'Дмитрий', 'Игоревич', 'Васильев', '+79531234567', 'dmitry@bk.ru', 3, 'г. Новосибирск, Красный пр., 45', true),
(4, 'Мария', 'Алексеевна', 'Федорова', '+79091234567', 'maria@gmail.com', 1, 'г. Москва, пр. Вернадского, 22', true),
(5, 'John', NULL, 'Smith', '+12125551234', 'john.smith@example.com', 4, '123 Broadway, NY', true);

-- ==========================================================
-- 3. ТОВАРЫ И ЦЕНЫ
-- ==========================================================

-- product (убрано поле origin_country_id)
INSERT INTO product (product_id, sku, name, description, unit_id, category_id, brand_id, is_active) VALUES
(1, 'SM-G998B', 'Samsung Galaxy S21 Ultra', 'Смартфон 6.8" 128GB', 1, 2, 1, true),
(2, 'IP12-128', 'Apple iPhone 12', '128GB Black', 1, 2, 2, true),
(3, 'LG-OLED55', 'LG OLED55C1', 'Телевизор 55" 4K', 1, 1, 3, true),
(4, 'XB-16B1', 'Bosch Series 4', 'Стиральная машина', 1, 5, 4, true),
(5, 'MBP-14', 'Apple MacBook Pro 14', 'M1 Pro 16GB/512GB', 1, 3, 2, true),
(6, 'XM-RN10', 'Xiaomi Redmi Note 10', '4/64GB', 1, 2, 5, true),
(7, 'VC-4S', 'Xiaomi Vacuum Cleaner', 'Робот-пылесос', 1, 7, 5, true),
(8, 'SSD-1TB', 'Samsung SSD 980', '1TB NVMe', 1, 4, 1, true),
(9, 'LG-Fridge', 'LG DoorCooling+', 'Холодильник 300л', 1, 6, 3, true),
(10, 'Bosch-Ph', 'Bosch PHP 6', 'Отбойный молоток', 1, 5, 4, true);

-- purchase_price (только product_id и price_value, без supplier_id, valid_from, valid_to)
INSERT INTO purchase_price (purchase_price_id, product_id, price_value) VALUES
(1, 1, 45000.00),
(2, 1, 46000.00),
(3, 2, 55000.00),
(4, 3, 80000.00),
(5, 4, 35000.00),
(6, 5, 120000.00),
(7, 6, 15000.00),
(8, 7, 18000.00),
(9, 8, 7000.00),
(10, 9, 42000.00),
(11, 10, 5500.00);

-- sale_price (только product_id, price_value, discount_amount; без shop_id, valid_from, valid_to)
INSERT INTO sale_price (sale_price_id, product_id, price_value, discount_amount) VALUES
(1, 1, 59990.00, 0),
(2, 1, 60990.00, 500.00),
(3, 2, 74990.00, 0),
(4, 2, 73990.00, 1000.00),
(5, 3, 99990.00, 5000.00),
(6, 4, 49990.00, 0),
(7, 5, 159990.00, 0),
(8, 6, 22990.00, 0),
(9, 6, 22990.00, 500.00),
(10, 7, 24990.00, 1000.00),
(11, 8, 9990.00, 0),
(12, 9, 54990.00, 0),
(13, 10, 8990.00, 0);

-- ==========================================================
-- 4. СКЛАДСКОЙ УЧЁТ И ДВИЖЕНИЯ
-- ==========================================================

-- stock (без last_updated, created_at по умолчанию)
INSERT INTO stock (stock_id, product_id, warehouse_id, quantity, reserved_quantity) VALUES
(1, 1, 1, 50, 5),
(2, 1, 2, 30, 2),
(3, 2, 1, 25, 10),
(4, 2, 2, 15, 0),
(5, 3, 1, 10, 1),
(6, 4, 2, 8, 0),
(7, 5, 2, 5, 1),
(8, 6, 1, 100, 20),
(9, 6, 3, 40, 0),
(10, 7, 3, 25, 5),
(11, 8, 1, 200, 30),
(12, 9, 2, 12, 2),
(13, 10, 1, 60, 0),
(14, 10, 3, 15, 0);

-- inventory_transaction (без reference_id; tx_id генерируется автоматически)
INSERT INTO inventory_transaction (product_id, warehouse_id, change_type, quantity_change, reference_type, created_at) VALUES
(1, 1, 'IN', 100, 'purchase', '2023-01-05 10:00:00+00'),
(1, 1, 'OUT', 50, 'sale', '2023-01-20 15:30:00+00'),
(2, 1, 'IN', 50, 'purchase', '2023-02-01 09:00:00+00'),
(2, 1, 'OUT', 25, 'sale', '2023-02-15 14:00:00+00'),
(3, 1, 'IN', 20, 'purchase', '2023-01-20 11:00:00+00'),
(3, 1, 'OUT', 10, 'sale', '2023-02-10 16:20:00+00'),
(6, 1, 'IN', 150, 'purchase', '2023-02-25 08:30:00+00'),
(6, 1, 'OUT', 50, 'sale', '2023-03-05 12:45:00+00'),
(8, 1, 'IN', 300, 'purchase', '2023-01-10 13:15:00+00'),
(8, 1, 'OUT', 100, 'sale', '2023-02-18 17:00:00+00');

-- ==========================================================
-- 5. ПЕРСОНАЛ
-- ==========================================================

INSERT INTO employee (employee_id, first_name, patronymic, last_name, position_id, phone, email, manager_id, shop_id, warehouse_id, is_active) VALUES
(1, 'Иван', 'Сергеевич', 'Петров', 3, '+79031234567', 'ivan.petrov@company.ru', NULL, 1, NULL, true),
(2, 'Ольга', 'Алексеевна', 'Сидорова', 1, '+79041234567', 'olga.s@company.ru', 1, 1, NULL, true),
(3, 'Сергей', 'Владимирович', 'Козлов', 2, '+79051234567', 'sergey.kozlov@company.ru', 1, 1, NULL, true),
(4, 'Анна', 'Дмитриевна', 'Соколова', 3, '+79061234567', 'anna.s@company.ru', NULL, 2, NULL, true),
(5, 'Максим', 'Игоревич', 'Лебедев', 1, '+79071234567', 'maxim.leb@company.ru', 4, 2, NULL, true),
(6, 'Денис', 'Андреевич', 'Морозов', 4, '+79081234567', 'denis.morozov@company.ru', NULL, NULL, 1, true),
(7, 'Екатерина', 'Павловна', 'Крылова', 5, '+79091234567', 'ekaterina.k@company.ru', 6, NULL, 1, true),
(8, 'Андрей', 'Николаевич', 'Тарасов', 4, '+79101234567', 'andrey.t@company.ru', 7, NULL, 2, true);

-- ==========================================================
-- 6. ПРОДАЖИ (без поля status)
-- ==========================================================

-- sale
INSERT INTO sale (sale_id, customer_id, shop_id, employee_id, sale_datetime) VALUES
(1, 1, 1, 2, '2023-02-10 12:30:00+00'),
(2, 2, 2, 5, '2023-02-15 15:45:00+00'),
(3, NULL, 1, 3, '2023-03-01 09:20:00+00'),
(4, 3, 3, NULL, '2023-03-10 18:10:00+00'),
(5, 4, 1, 2, '2023-03-20 14:00:00+00'),
(6, 5, 2, 5, '2023-04-05 11:15:00+00');

-- sale_item (без final_price, генерируется автоматически)
INSERT INTO sale_item (sale_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 1, 59990.00, 0),
(1, 6, 2, 22990.00, 1000.00),
(2, 2, 1, 73990.00, 1000.00),
(2, 9, 1, 54990.00, 0),
(3, 8, 3, 9990.00, 0),
(4, 7, 1, 24990.00, 1000.00),
(5, 3, 1, 99990.00, 5000.00),
(6, 5, 1, 159990.00, 0);