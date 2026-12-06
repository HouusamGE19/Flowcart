-- Portfolio catalog based on the transparent product images supplied by the project owner.
-- image_url points at Angular public assets; the original PNG bytes are kept unchanged.

UPDATE products
SET active = FALSE
WHERE sku IN (
  'JMP21-RED-CQ4229-100',
  'JMP21-GREEN-CQ4229-007',
  'JMP21-GRAPE-CQ4229-101',
  'JMP21-BLUE-FD9908-141'
);

INSERT INTO products (
  id, sku, name, price_cents, active,
  brand, style_code, colorway, description, image_url
) VALUES
(
  '81111111-1111-1111-1111-111111111111',
  'AJ1-OW-CHICAGO-AA3834-101',
  'Off-White x Air Jordan 1 Retro High OG Chicago',
  19000, TRUE,
  'JORDAN', 'AA3834-101', 'White / Black / Varsity Red',
  'The deconstructed Chicago colorway from The Ten collaboration, used as FlowCart''s lead editorial product.',
  '/products/air-jordan-1-off-white-chicago.png'
),
(
  '82222222-2222-2222-2222-222222222222',
  'AJ4-FIRERED-DC7770-160',
  'Air Jordan 4 Retro Fire Red',
  20000, TRUE,
  'JORDAN', 'DC7770-160', 'White / Black / Tech Grey / Fire Red',
  'The 2020 Fire Red retro: white leather, black structure and sharp red accents.',
  '/products/air-jordan-4-fire-red.png'
),
(
  '83333333-3333-3333-3333-333333333333',
  'AZG-FIRSTGAME-941911-100',
  'Nike Air Zoom Generation First Game',
  17500, TRUE,
  'NIKE', '941911-100', 'White / Varsity Crimson / Midnight Navy',
  'The First Game colorway of the Air Zoom Generation, presented as part of the FlowCart basketball archive.',
  '/products/nike-air-zoom-generation-first-game.png'
),
(
  '84444444-4444-4444-4444-444444444444',
  'AJ11-BRED-378037-061',
  'Air Jordan 11 Retro Playoffs Bred',
  22000, TRUE,
  'JORDAN', '378037-061', 'Black / White / Varsity Red',
  'The 2019 Playoffs Bred retro with black patent leather, white midsole and red translucent outsole.',
  '/products/air-jordan-11-bred.png'
),
(
  '85555555-5555-5555-5555-555555555555',
  'PKDM-BW-898033-001',
  'Nike Pocket Knife DM',
  13000, TRUE,
  'NIKE', '898033-001', 'Black / White',
  'A black-and-white Nike Sportswear model with an adjustable cinching system and segmented tooling.',
  '/products/nike-pocket-knife-dm.png'
)
ON CONFLICT (sku) DO UPDATE SET
  name = EXCLUDED.name,
  price_cents = EXCLUDED.price_cents,
  active = EXCLUDED.active,
  brand = EXCLUDED.brand,
  style_code = EXCLUDED.style_code,
  colorway = EXCLUDED.colorway,
  description = EXCLUDED.description,
  image_url = EXCLUDED.image_url;
