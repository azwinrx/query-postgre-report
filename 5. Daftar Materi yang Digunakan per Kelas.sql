--5. Daftar Materi yang Digunakan per Kelas
SELECT 
    c.name AS nama_kelas,
    m.title AS judul_materi,
    m.file_url,
    u.name AS diupload_oleh,
    m.created_at AS tanggal_upload
FROM materials m
JOIN material_classrooms mc ON m.id = mc.material_id
JOIN classrooms c ON mc.classroom_id = c.id
LEFT JOIN users u ON m.uploaded_by = u.id
WHERE m.deleted_at IS NULL 
  AND c.deleted_at IS NULL;