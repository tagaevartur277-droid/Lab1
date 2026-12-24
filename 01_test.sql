BEGIN;
DO $$
BEGIN
 BEGIN
  INSERT INTO mail SELECT 2,track,received_at,declared_value,cost,paid,sent_at
  FROM mail WHERE track='00101';
  RAISE EXCEPTION 'Дубликат принят';
 EXCEPTION WHEN unique_violation THEN RAISE NOTICE 'Повтор трека отклонён';
 END;
 BEGIN
  INSERT INTO offices(address,city,district,postal_code,phone)
  VALUES ('Дом 77','Тула','Центр','115054','123');
  RAISE EXCEPTION 'Повтор индекса принят';
 EXCEPTION WHEN unique_violation THEN RAISE NOTICE 'Повтор индекса отклонён';
 END;
 BEGIN
  INSERT INTO mail VALUES (999,'TEST999',now(),100,120,true,NULL);
  RAISE EXCEPTION 'Нет проверки ссылки';
 EXCEPTION WHEN foreign_key_violation THEN RAISE NOTICE 'Неверное отделение отклонено';
 END;
END $$;
UPDATE offices SET office_id=101 WHERE office_id=1;
SELECT count(*) AS after_update FROM mail WHERE office_id=101;
DELETE FROM offices WHERE office_id=101;
SELECT count(*) AS after_delete FROM mail WHERE office_id=101;
ROLLBACK;
SELECT count(*) AS restored FROM mail WHERE office_id=1;
