--10. Daftar Notifikasi per User (Read vs Unread)
SELECT 
    u.name AS nama_user,
    COUNT(CASE WHEN n.is_read = FALSE THEN 1 END) AS belum_dibaca,
    COUNT(CASE WHEN n.is_read = TRUE THEN 1 END) AS sudah_dibaca,
    COUNT(n.id) AS total_notifikasi
FROM users u
LEFT JOIN notifications n ON u.id = n.user_id
WHERE u.deleted_at IS NULL
GROUP BY u.id, u.name;