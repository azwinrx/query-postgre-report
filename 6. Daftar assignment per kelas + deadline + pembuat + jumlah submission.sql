--6. Daftar assignment per kelas + deadline + pembuat + jumlah submission
SELECT 
    c.name AS nama_kelas,
    a.title AS judul_tugas,
    a.deadline,
    u.name AS pembuat_soal,
    COUNT(sub.id) AS jumlah_yang_mengumpulkan
FROM assignments a
JOIN classrooms c ON a.classroom_id = c.id
LEFT JOIN users u ON a.created_by = u.id
LEFT JOIN assignment_submissions sub ON a.id = sub.assignment_id
WHERE a.deleted_at IS NULL 
  AND c.deleted_at IS NULL
GROUP BY a.id, c.name, a.title, a.deadline, u.name;
