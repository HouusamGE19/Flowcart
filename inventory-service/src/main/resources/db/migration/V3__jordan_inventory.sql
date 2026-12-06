DELETE FROM inventory_items
WHERE sku IN ('LAPTOP-PRO-14','HEADSET-NC-01','KEYBOARD-MECH-01','MOUSE-PRO-01','DISPLAY-27-4K','DOCK-12-01')
  AND reserved_quantity = 0;

INSERT INTO inventory_items(sku, available_quantity, reserved_quantity, version) VALUES
('JMP21-RED-CQ4229-100', 24, 0, 0),
('JMP21-GREEN-CQ4229-007', 17, 0, 0),
('JMP21-GRAPE-CQ4229-101', 11, 0, 0),
('JMP21-BLUE-FD9908-141', 29, 0, 0)
ON CONFLICT (sku) DO NOTHING;
