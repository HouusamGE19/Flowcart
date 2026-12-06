INSERT INTO inventory_items(sku, available_quantity, reserved_quantity, version) VALUES
('MOUSE-PRO-01', 85, 0, 0),
('DISPLAY-27-4K', 18, 0, 0),
('DOCK-12-01', 44, 0, 0)
ON CONFLICT (sku) DO NOTHING;
