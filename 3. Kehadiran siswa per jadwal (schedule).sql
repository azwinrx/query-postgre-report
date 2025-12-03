--3. Kehadiran siswa per jadwal (schedule)
SELECT 
    c.name AS nama_kelas,
    s.topic AS topik_pertemuan,
    s.start_time AS waktu_mulai,
    u.name AS nama_siswa,
    a.status AS status_kehadiran,
    a.checked_at AS waktu_check_in
FROM schedules s
JOIN classrooms c ON s.classroom_id = c.id
JOIN attendances a ON s.id = a.schedule_id
JOIN users u ON a.user_id = u.id
WHERE s.deleted_at IS NULL 
  AND c.deleted_at IS NULL 
  AND u.deleted_at IS NULL
ORDER BY s.start_time DESC, u.name;
