-- Product DB (localhost:5435 / products)
-- pgAdmin: products veritabanını seç → Query Tool → bu dosyayı aç → F5

INSERT INTO outbox (id, aggregate_type, aggregate_id, event_type, payload, error_message, retry_count, created_at, processed_at, status)
VALUES
    (gen_random_uuid(), 'Product', 'P-1001', 'ProductCreated', '{"name":"iPhone 16 Pro","price":74999,"category":"Telefon"}', NULL, 0, NOW() - INTERVAL '2 days', NULL, 'PENDING'),
    (gen_random_uuid(), 'Product', 'P-1002', 'ProductCreated', '{"name":"Samsung Galaxy S25","price":54999,"category":"Telefon"}', NULL, 0, NOW() - INTERVAL '1 day', NOW() - INTERVAL '23 hours', 'SENT'),
    (gen_random_uuid(), 'Product', 'P-1003', 'ProductCreated', '{"name":"MacBook Air M4","price":49999,"category":"Laptop"}', NULL, 0, NOW() - INTERVAL '12 hours', NULL, 'PENDING'),
    (gen_random_uuid(), 'Product', 'P-1004', 'ProductUpdated', '{"name":"AirPods Pro 3","price":9999,"stock":120}', NULL, 0, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 hours', 'SENT'),
    (gen_random_uuid(), 'Product', 'P-1005', 'ProductCreated', '{"name":"PlayStation 5 Pro","price":29999,"category":"Oyun"}', NULL, 1, NOW() - INTERVAL '3 hours', NULL, 'FAILED'),
    (gen_random_uuid(), 'Product', 'P-1006', 'ProductCreated', '{"name":"Logitech MX Master 4","price":4299,"category":"Aksesuar"}', NULL, 0, NOW() - INTERVAL '1 hour', NULL, 'PENDING'),
    (gen_random_uuid(), 'Product', 'P-1007', 'ProductDeleted', '{"name":"Eski Model TV","reason":"stok bitti"}', 'Kafka timeout', 3, NOW() - INTERVAL '30 minutes', NULL, 'FAILED'),
    (gen_random_uuid(), 'Product', 'P-1008', 'ProductCreated', '{"name":"Dyson V15","price":24999,"category":"Ev Aletleri"}', NULL, 0, NOW() - INTERVAL '10 minutes', NOW() - INTERVAL '5 minutes', 'SENT');

SELECT status, COUNT(*) AS adet FROM outbox GROUP BY status ORDER BY status;
SELECT id, aggregate_id, event_type, status, created_at FROM outbox ORDER BY created_at DESC;
