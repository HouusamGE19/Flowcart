-- Keep historical stock rows if they are currently reserved by an in-flight order.
DELETE FROM inventory_items
WHERE sku IN (
  'JMP21-RED-CQ4229-100',
  'JMP21-GREEN-CQ4229-007',
  'JMP21-GRAPE-CQ4229-101',
  'JMP21-BLUE-FD9908-141'
)
AND reserved_quantity = 0;

INSERT INTO inventory_items(sku, available_quantity, reserved_quantity, version) VALUES
('AJ1-OW-CHICAGO-AA3834-101', 12, 0, 0),
('AJ4-FIRERED-DC7770-160', 18, 0, 0),
('AZG-FIRSTGAME-941911-100', 9, 0, 0),
('AJ11-BRED-378037-061', 14, 0, 0),
('PKDM-BW-898033-001', 25, 0, 0)
ON CONFLICT (sku) DO NOTHING;
