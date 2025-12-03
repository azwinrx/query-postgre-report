--4. Rekap Kehadiran Bulanan per Siswa
SELECT 
    u.name AS nama_siswa,
    c.name AS nama_kelas,
    TO_CHAR(s.start_time, 'Month YYYY') AS bulan,
    COUNT(CASE WHEN a.status = 'present' THEN 1 END) AS total_hadir,
    COUNT(CASE WHEN a.status = 'late' THEN 1 END) AS total_terlambat,
    COUNT(CASE WHEN a.status = 'absent' THEN 1 END) AS total_alpa,
    COUNT(CASE WHEN a.status = 'excused' THEN 1 END) AS total_izin
FROM attendances a
JOIN schedules s ON a.schedule_id = s.id
JOIN classrooms c ON s.classroom_id = c.id
JOIN users u ON a.user_id = u.id
WHERE s.deleted_at IS NULL 
  AND u.deleted_at IS NULL
GROUP BY u.id, u.name, c.id, c.name, bulan
ORDER BY bulan DESC, u.name;