SELECT
    date(start_time) AS Дата,
    substring(ts.start_time::VARCHAR, 12, 5) AS Время_начала,
    substring(ts.end_time::VARCHAR, 12, 5) AS Время_конца,
	r.full_name AS Участник,
	ins.full_name AS Стажер,
	i.status AS Статус
FROM interviews i 
JOIN time_slots ts ON i.time_slot_id = ts.time_slot_id
JOIN respondents r ON i.id_respondents = r.id_respondents
JOIN interns ins ON i.id_interns = ins.id_interns
WHERE ts.start_time >= '2026-01-12'
  AND ts.end_time <= '2026-01-13 23:59:59'
ORDER BY ts.start_time;