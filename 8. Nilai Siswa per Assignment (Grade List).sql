--8. Nilai Siswa per Assignment (Grade List)
SELECT 
    c.name AS nama_kelas,
    a.title AS judul_tugas,
    u.name AS nama_siswa,
    g.grade AS nilai,
    g.feedback AS masukan_mentor
FROM grades g
JOIN assignments a ON g.assignment_id = a.id
JOIN classrooms c ON a.classroom_id = c.id
JOIN users u ON g.student_id = u.id
WHERE a.deleted_at IS NULL 
  AND u.deleted_at IS NULL;