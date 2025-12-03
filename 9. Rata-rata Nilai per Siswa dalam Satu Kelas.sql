--9. Rata-rata Nilai per Siswa dalam Satu Kelas
SELECT 
    c.name AS nama_kelas,
    u.name AS nama_siswa,
    ROUND(AVG(g.grade), 2) AS rata_rata_nilai,
    COUNT(g.id) AS jumlah_tugas_dinilai
FROM grades g
JOIN assignments a ON g.assignment_id = a.id
JOIN classrooms c ON a.classroom_id = c.id
JOIN users u ON g.student_id = u.id
WHERE a.deleted_at IS NULL 
  AND u.deleted_at IS NULL
GROUP BY c.id, c.name, u.id, u.name
ORDER BY rata_rata_nilai DESC;