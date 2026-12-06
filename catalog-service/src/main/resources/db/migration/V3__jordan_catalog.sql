ALTER TABLE products ADD COLUMN IF NOT EXISTS brand VARCHAR(80);
ALTER TABLE products ADD COLUMN IF NOT EXISTS style_code VARCHAR(80);
ALTER TABLE products ADD COLUMN IF NOT EXISTS colorway VARCHAR(180);
ALTER TABLE products ADD COLUMN IF NOT EXISTS description VARCHAR(700);
ALTER TABLE products ADD COLUMN IF NOT EXISTS image_url VARCHAR(1200);

UPDATE products
SET active = FALSE
WHERE sku IN ('LAPTOP-PRO-14','HEADSET-NC-01','KEYBOARD-MECH-01','MOUSE-PRO-01','DISPLAY-27-4K','DOCK-12-01');

INSERT INTO products (id, sku, name, price_cents, active, brand, style_code, colorway, description, image_url) VALUES
('71111111-1111-1111-1111-111111111111', 'JMP21-RED-CQ4229-100', 'Jordan Jumpman 2021 PF', 13400, TRUE, 'JORDAN', 'CQ4229-100', 'White / Black / University Red', 'Performance basketball shoe with an arc-shaped Flightwire design and responsive forefoot cushioning. Demo catalog entry for the FlowCart portfolio.', 'https://www.thenextsole.com/storage/images/CQ4229-100.png'),
('72222222-2222-2222-2222-222222222222', 'JMP21-GREEN-CQ4229-007', 'Jordan Jumpman 2021 PF', 13900, TRUE, 'JORDAN', 'CQ4229-007', 'Black / Green / White', 'Black, white and green Jumpman 2021 PF colorway used as a real-product demo inside the FlowCart event-driven checkout.', 'https://cdn.shopify.com/s/files/1/0603/3031/1875/files/2_c165def4-2973-470f-8137-10d522995887_1920x.jpg?=75&v=1708766724'),
('73333333-3333-3333-3333-333333333333', 'JMP21-GRAPE-CQ4229-101', 'Jordan Jumpman 2021 PF Grape', 14900, TRUE, 'JORDAN', 'CQ4229-101', 'White / Purple / Teal', 'White, purple and teal Grape colorway presented as a real-product demo inside the FlowCart catalog.', 'https://cdn.shopify.com/s/files/1/0603/3031/1875/files/main-square_82c72b21-7337-4fed-afd9-f7eaa72a730c.jpg?v=1708766716'),
('74444444-4444-4444-4444-444444444444', 'JMP21-BLUE-FD9908-141', 'Jordan Jumpman 2021 PF', 12900, TRUE, 'JORDAN', 'FD9908-141', 'White / Blue / Orange', 'White, blue and orange Jumpman 2021 PF colorway used to demonstrate product variants and inventory-backed ordering.', 'https://cdn.shopify.com/s/files/1/0603/3031/1875/files/main-square_98a6f517-aa57-42fe-a787-809a0509d4df_3840x.jpg?=75&v=1708333723')
ON CONFLICT (sku) DO UPDATE SET
  name = EXCLUDED.name,
  price_cents = EXCLUDED.price_cents,
  active = EXCLUDED.active,
  brand = EXCLUDED.brand,
  style_code = EXCLUDED.style_code,
  colorway = EXCLUDED.colorway,
  description = EXCLUDED.description,
  image_url = EXCLUDED.image_url;
