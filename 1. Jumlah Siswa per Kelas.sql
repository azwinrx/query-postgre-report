--1. Jumlah Siswa per Kelas
SELECT 
    c.name AS nama_kelas,
    COUNT(cs.student_id) AS jumlah_siswa
FROM classrooms c
LEFT JOIN classroom_students cs ON c.id = cs.classroom_id
LEFT JOIN users u ON cs.student_id = u.id
WHERE c.deleted_at IS NULL 
  AND (u.deleted_at IS NULL OR u.id IS NULL)
GROUP BY c.id, c.name;
