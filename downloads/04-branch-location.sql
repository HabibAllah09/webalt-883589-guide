-- الدرس 17: مكان كل فرع على الخريطة
ALTER TABLE Branches ADD
    Latitude  DECIMAL(9,6) NULL,   -- خط العرض  (مثال: 32.701900)
    Longitude DECIMAL(9,6) NULL;   -- خط الطول (مثال: 35.297100)
GO

-- مواقع للتجربة فقط
UPDATE Branches SET Latitude = 32.701900, Longitude = 35.297100 WHERE Id = 1;
UPDATE Branches SET Latitude = 32.708000, Longitude = 35.310000 WHERE Id = 2;
