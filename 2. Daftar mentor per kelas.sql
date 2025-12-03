--2. Daftar mentor per kelas
SELECT 
    c.name AS nama_kelas,
    u.name AS nama_mentor,
    u.email AS email_mentor
FROM classrooms c
JOIN classroom_mentors cm ON c.id = cm.classroom_id
JOIN users u ON cm.mentor_id = u.id
WHERE c.deleted_at IS NULL 
  AND u.deleted_at IS NULL
ORDER BY c.name;