SELECT *
FROM NhanVien
WHERE PhongBan = 'Kinh doanh'
  AND NamSinh < 1996;

SELECT *
FROM NhanVien
WHERE ChucVu = 'Trưởng phòng'
   OR ChucVu = 'Trưởng nhóm';

SELECT *
FROM NhanVien
WHERE PhongBan = 'Kỹ thuật';

SELECT *
FROM NhanVien
WHERE PhongBan = 'Marketing'
  AND ChucVu = 'Trưởng phòng';

