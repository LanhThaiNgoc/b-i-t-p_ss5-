SELECT *
FROM DonHang
WHERE TongGiaTri > 1000000;

SELECT *
FROM DonHang
WHERE ThanhPhoGiaoHang = 'TP. Hồ Chí Minh';

SELECT *
FROM DonHang
ORDER BY TongGiaTri DESC;

SELECT DISTINCT ThanhPhoGiaoHang
FROM DonHang;
