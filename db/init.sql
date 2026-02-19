CREATE TABLE IF NOT EXISTS contacts (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    email       VARCHAR(255) NOT NULL,
    phone       VARCHAR(50),
    message     TEXT,
    created_at  TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS products (
    id          SERIAL PRIMARY KEY,
    title       VARCHAR(255) NOT NULL,
    description TEXT,
    price       NUMERIC(10, 2) NOT NULL DEFAULT 0,
    image_url   VARCHAR(512),
    created_at  TIMESTAMP DEFAULT NOW()
);

INSERT INTO products (title, description, price) VALUES
    ('Футболка', 'Хлопок 100%, шелкография', 890.00),
    ('Худи', 'Флис, вышивка логотипа', 2490.00),
    ('Шопер', 'Хлопковая сумка с принтом', 390.00),
    ('Кружка', 'Керамика, деколь', 490.00),
    ('Блокнот', 'А5, твёрдая обложка', 350.00),
    ('Стикерпак', '10 стикеров, винил', 90.00);
