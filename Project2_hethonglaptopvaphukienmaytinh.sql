CREATE DATABASE Project2_hthonglaptopvaphukienmaytinh;


USE Project2_hthonglaptopvaphukienmaytinh;

CREATE TABLE ThuongHieu (
    MaTH INT IDENTITY(1,1) PRIMARY KEY,
    TenTH NVARCHAR(100) NOT NULL,
    QuocGia NVARCHAR(50)
);

CREATE TABLE SanPham (
    MaSP INT IDENTITY(1,1) PRIMARY KEY,
    TenSP NVARCHAR(150) NOT NULL,
    LoaiSP NVARCHAR(20) CHECK (LoaiSP IN ('Laptop', 'PhuKien')),
    Gia DECIMAL(15,2) NOT NULL,
    SoLuong INT DEFAULT 0,
    MoTa NVARCHAR(MAX),
    MaTH INT,
    FOREIGN KEY (MaTH) REFERENCES ThuongHieu(MaTH)
);

CREATE TABLE Laptop (
    MaSP INT PRIMARY KEY,
    CPU NVARCHAR(100),
    RAM NVARCHAR(50),
    OCung NVARCHAR(100),
    CardDoHoa NVARCHAR(100),
    HeDieuHanh NVARCHAR(100),
    ManHinh NVARCHAR(50),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP) ON DELETE CASCADE
);

CREATE TABLE PhuKien (
    MaSP INT PRIMARY KEY,
    LoaiPK NVARCHAR(100),
    ThongSo NVARCHAR(200),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP) ON DELETE CASCADE
);

CREATE TABLE KhachHang (
    MaKH INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SDT NVARCHAR(20),
    Email NVARCHAR(100),
    DiaChi NVARCHAR(200)
);

CREATE TABLE NhanVien (
    MaNV INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    ChucVu NVARCHAR(50),
    SDT NVARCHAR(20),
    Email NVARCHAR(100)
);

CREATE TABLE HoaDon (
    MaHD INT IDENTITY(1,1) PRIMARY KEY,
    NgayLap DATE NOT NULL,
    MaKH INT,
    MaNV INT,
    TongTien DECIMAL(15,2),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE CTHoaDon (
    MaHD INT,
    MaSP INT,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(15,2) NOT NULL,
    PRIMARY KEY (MaHD, MaSP),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD) ON DELETE CASCADE,
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

INSERT INTO ThuongHieu (TenTH, QuocGia) VALUES
(N'Asus', N'Trung Quốc'),
(N'Dell', N'Mỹ'),
(N'HP', N'Mỹ'),
(N'Lenovo', N'Trung Quốc'),
(N'Acer', N'Đài Loan');

SELECT * FROM ThuongHieu;

INSERT INTO SanPham (TenSP, LoaiSP, Gia, SoLuong, MoTa, MaTH) VALUES
(N'Laptop Asus Vivobook', 'Laptop', 15000000, 10, N'Laptop văn phòng', 1),
(N'Laptop Dell Inspiron', 'Laptop', 20000000, 8, N'Laptop học tập', 2),
(N'Laptop HP Pavilion', 'Laptop', 18000000, 7, N'Laptop mỏng nhẹ', 3),
(N'Chuột Logitech', 'PhuKien', 500000, 20, N'Chuột không dây', 2),
(N'Tai nghe Acer Nitro', 'PhuKien', 800000, 15, N'Tai nghe gaming', 5);

SELECT * FROM SanPham;

INSERT INTO Laptop (MaSP, CPU, RAM, OCung, CardDoHoa, HeDieuHanh, ManHinh) VALUES
(1, N'Intel i5', N'8GB', N'SSD 512GB', N'Intel Iris', N'Windows 11', N'15.6 inch'),
(2, N'Intel i7', N'16GB', N'SSD 1TB', N'NVIDIA GTX 1650', N'Windows 11', N'15.6 inch'),
(3, N'AMD Ryzen 5', N'8GB', N'SSD 512GB', N'AMD Radeon', N'Windows 11', N'14 inch');

SELECT * FROM PhuKien;

INSERT INTO PhuKien (MaSP, LoaiPK, ThongSo) VALUES
(4, N'Chuột', N'Không dây 2.4GHz, DPI 1600'),
(5, N'Tai nghe', N'Âm thanh vòm 7.1, Micro khử ồn');

INSERT INTO KhachHang (HoTen, SDT, Email, DiaChi) VALUES
(N'Nguyễn Văn A', '0901234567', 'a@gmail.com', N'Hà Nội'),
(N'Trần Thị B', '0912345678', 'b@gmail.com', N'Hải Phòng'),
(N'Lê Văn C', '0923456789', 'c@gmail.com', N'Đà Nẵng'),
(N'Phạm Thị D', '0934567890', 'd@gmail.com', N'HCM'),
(N'Hoàng Văn E', '0945678901', 'e@gmail.com', N'Cần Thơ');

SELECT * FROM KhachHang;

INSERT INTO NhanVien (HoTen, ChucVu, SDT, Email) VALUES
(N'Đinh Văn Hiếu', N'Quản lý', '0961234567', 'hieu@gmail.com'),
(N'Nguyễn Đức Thành', N'Nhân viên bán hàng', '0971234567', 'thanh@gmail.com'),
(N'Phạm Hoàng Nam', N'Thủ kho', '0981234567', 'nam@gmail.com'),
(N'Lê Thị Mai', N'Kế toán', '0991234567', 'mai@gmail.com'),
(N'Bùi Văn Phúc', N'Bảo trì', '0951234567', 'phuc@gmail.com');

SELECT * FROM NhanVien;

INSERT INTO HoaDon (NgayLap, MaKH, MaNV, TongTien) VALUES
('2025-08-01', 1, 1, 15000000),
('2025-08-02', 2, 2, 20000000),
('2025-08-03', 3, 3, 18000000),
('2025-08-04', 4, 4, 500000),
('2025-08-05', 5, 5, 800000);
SELECT * FROM HoaDon;

INSERT INTO CTHoaDon (MaHD, MaSP, SoLuong, DonGia) VALUES
(1, 1, 1, 15000000),
(2, 2, 1, 20000000),
(3, 3, 1, 18000000),
(4, 4, 1, 500000),
(5, 5, 1, 800000);

SELECT * FROM CTHoaDon;