-- Ожидается 23505. Отдельная проверка.
INSERT INTO mail SELECT 2,track,received_at,declared_value,cost,paid,sent_at
FROM mail WHERE track='00101';