--7. Riwayat Submission Tugas per Siswa
SELECT 
    u.name AS nama_siswa,
    a.title AS judul_tugas,
    sub.created_at AS waktu_submit,
    a.deadline AS tenggat_waktu,
    CASE 
        WHEN sub.created_at > a.deadline THEN 'Terlambat'
        ELSE 'Tepat Waktu'
    END AS status_pengumpulan
FROM assignment_submissions sub
JOIN users u ON sub.student_id = u.id
JOIN assignments a ON sub.assignment_id = a.id
WHERE u.deleted_at IS NULL 
  AND a.deleted_at IS NULL
ORDER BY sub.created_at DESC;
