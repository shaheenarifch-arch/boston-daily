-- UK ads only on UK pages (editor rule, Nov 2026). The eight Turbopass city passes (Awin 100613) use ezpass.uk images
-- and were marked for US and UK, so the York City Pass showed in the US front page "Shop the day" band.
-- They stay available on UK pages, where the ezpass.uk ad already runs.
UPDATE products SET regions = 'UK', updated_at = '2026-12-09T01:20:00.000Z' WHERE merchant_id = 'awin-100613' AND regions = 'US,UK';
