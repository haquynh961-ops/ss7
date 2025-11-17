create database Quanly;
use Quanly;
create table Quan_ly_nguoi_dung  ( 
id_nhat_ky INT PRIMARY KEY,
id_nguoi_dung INT,
id_bai_viet INT,
chuyen_muc VARCHAR(100),
thoi_gian_doc_giay INT,
ngay_ghi_nhat_ky DATE
);
INSERT INTO LichSuDoc (id, id_nguoi_dung, id_bai_viet, chuyen_muc, thoi_gian_doc, ngay_doc) VALUES
(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');
SELECT 
    id_nguoi_dung,
    SUM(thoi_gian_doc) AS tong_thoi_gian_doc
FROM LichSuDoc
GROUP BY id_nguoi_dung
ORDER BY tong_thoi_gian_doc DESC;
SELECT 
    chuyen_muc,
    COUNT(*) AS so_luot_doc
FROM LichSuDoc
GROUP BY chuyen_muc;
SELECT 
    id_bai_viet
FROM LichSuDoc
GROUP BY id_bai_viet
HAVING COUNT(DISTINCT id_nguoi_dung) > 1;
SELECT 
    id_nguoi_dung,
    AVG(thoi_gian_doc) AS thoi_gian_trung_binh
FROM LichSuDoc
GROUP BY id_nguoi_dung
HAVING AVG(thoi_gian_doc) > 350;
