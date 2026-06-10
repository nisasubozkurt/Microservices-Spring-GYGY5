-- User DB (localhost:5434 / users)
-- pgAdmin: users veritabanını seç → Query Tool → bu dosyayı aç → F5

INSERT INTO processed_events (event_id, processed_at)
VALUES
    (gen_random_uuid(), NOW() - INTERVAL '3 days'),
    (gen_random_uuid(), NOW() - INTERVAL '2 days'),
    (gen_random_uuid(), NOW() - INTERVAL '1 day'),
    (gen_random_uuid(), NOW() - INTERVAL '18 hours'),
    (gen_random_uuid(), NOW() - INTERVAL '6 hours'),
    (gen_random_uuid(), NOW() - INTERVAL '2 hours'),
    (gen_random_uuid(), NOW() - INTERVAL '45 minutes'),
    (gen_random_uuid(), NOW() - INTERVAL '10 minutes'),
    (gen_random_uuid(), NOW() - INTERVAL '2 minutes'),
    (gen_random_uuid(), NOW());

SELECT COUNT(*) AS toplam_event FROM processed_events;
SELECT event_id, processed_at FROM processed_events ORDER BY processed_at DESC LIMIT 10;
