create database ql_banhang
use ql_banhang


-- Bảng Loại sản phẩm
CREATE TABLE LoaiSanPham (
    MaLoai INT PRIMARY KEY,
    TenLoai NVARCHAR(100) NOT NULL
);

-- Bảng Nhà cung cấp
CREATE TABLE NhaCungCap (
    MaNCC INT PRIMARY KEY,
    TenNCC NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(200),
    SDT NVARCHAR(15),
    Email NVARCHAR(100)
);

-- Bảng Kho
CREATE TABLE Kho (
    MaKho INT PRIMARY KEY,
    TenKho NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(200)
);

-- Bảng Sản phẩm
CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,
    TenSP NVARCHAR(100),
    MaLoai INT FOREIGN KEY REFERENCES LoaiSanPham(MaLoai),
    MaNCC INT FOREIGN KEY REFERENCES NhaCungCap(MaNCC),
    MaKho INT FOREIGN KEY REFERENCES Kho(MaKho),
    DonGia FLOAT,
    SoLuong INT,
    MoTa NVARCHAR(MAX),
	HinhAnhChinh NVARCHAR(255)
);



-- Bảng Bảo hành
CREATE TABLE BaoHanh (
    MaBH INT PRIMARY KEY,
    MaSP INT,
    ThoiHan INT, -- số tháng bảo hành
    DieuKien NVARCHAR(200),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);
drop table BaoHanh

-- Bảng Hóa đơn
CREATE TABLE HoaDon (
	MaHD INT IDENTITY(1,1) PRIMARY KEY,
	serId INT,
    NgayLap DATE NOT NULL,
    TongTien DECIMAL(18,2),
	TenNguoiNhan NVARCHAR(100),
    DiaChiGiaoHang NVARCHAR(255),
    SoDienThoai NVARCHAR(20),
	Ghichu NVARCHAR(1000),
	foreign key(serID) references users(serId)
);

-- bang hinh anh
CREATE TABLE HinhAnhSanPham (
    MaHinh INT IDENTITY(1,1) PRIMARY KEY,
    MaSP INT NOT NULL,
    DuongDan NVARCHAR(255) NOT NULL,
    IsChinh BIT DEFAULT 0, -- 1 = ảnh đại diện
    ThuTu INT DEFAULT 1,
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP) ON DELETE CASCADE
);


-- Bảng Chi tiết hóa đơn
CREATE TABLE ChiTietHoaDon (
    MaHD INT,
    MaSP INT,
    SoLuong INT,
    DonGia DECIMAL(18,2),
    PRIMARY KEY (MaHD, MaSP),
	CONSTRAINT FK_ChiTietHoaDon_HoaDon FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
	CONSTRAINT FK_Masp FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP) ON DELETE CASCADE
);

CREATE TABLE DonHang (
    MaDonHang INT IDENTITY PRIMARY KEY,
    UserId INT NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    TrangThai NVARCHAR(50) DEFAULT N'Chờ duyệt',
    DiaChiGiaoHang NVARCHAR(255),
    TongTien DECIMAL(18,2),
	    TenNguoiNhan NVARCHAR(100),
    SoDienThoai NVARCHAR(20),
    Ghichu NVARCHAR(255),
    FOREIGN KEY (UserId) REFERENCES users(SerId)
);

CREATE TABLE ChiTietDonHang (
    MaCT INT IDENTITY PRIMARY KEY,
    MaDonHang INT,
    MaSP INT,
    SoLuong INT,
    DonGia DECIMAL(18,2),
    FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

create table users
(
	SerId INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(100) UNIQUE NOT NULL,
    PasswordHash NVARCHAR(255) NOT NULL,
    Role NVARCHAR(50) DEFAULT N'user', 
    FullName NVARCHAR(150),
    Email NVARCHAR(100) UNIQUE,
    Phone NVARCHAR(20),
    DiaChi NVARCHAR(255),
    IsActive BIT DEFAULT 1,
    CreatedAt DATETIME DEFAULT GETDATE()

)

INSERT INTO Users (UserName, PasswordHash, Role) VALUES ('admin', '123456', 'Admin');
-------------------------------
		-- NHẬP LIỆU--
-------------------------------
-- BẢNG LOAISP
INSERT INTO LoaiSanPham VALUES
(1, N'Laptop'),
(2, N'Điện thoại'),
(3, N'Tai nghe');
GO

-- Kho
INSERT INTO Kho VALUES
(1, N'Kho Trung Tâm', N'123 Nguyễn Văn Linh, Q7, TP.HCM'),
(2, N'Kho Hà Nội', N'45 Giải Phóng, Hà Nội'),
(3, N'Kho Đà Nẵng', N'89 Điện Biên Phủ, Đà Nẵng');
GO

-- Nhà cung cấp
INSERT INTO NhaCungCap VALUES
(1, N'Samsung Việt Nam', N'Bắc Ninh', N'0901234567', N'samsung@gmail.com'),
(2, N'Apple Việt Nam', N'TP.HCM', N'0907654321', N'apple@gmail.com'),
(3, N'Dell Việt Nam', N'TP.HCM', N'0911111111', N'dellvn@gmail.com'),
(4, N'Asus Việt Nam', N'Đà Nẵng', N'0914445555', N'asusvn@gmail.com'),
(5, N'MSI Việt Nam', N'Hà Nội', N'0952223333', N'msi@gmail.com'),
(6, N'Logitech', N'Singapore', N'0939990000', N'logitech@gmail.com');
GO

-- Sản phẩm (thêm hình ảnh + mô tả)
INSERT INTO SanPham (MaSP, TenSP, MaLoai, MaNCC, MaKho, DonGia, SoLuong, MoTa, HinhAnhChinh)
VALUES
-- Laptop
(1, N'Dell XPS 13', 1, 3, 1, 32000000, 10, N'Laptop cao cấp với viền mỏng, hiệu năng mạnh mẽ, pin lâu.','images/dellxps13.jpg'),
(2, N'Asus ZenBook 14', 1, 4, 1, 26000000, 8, N'Mỏng nhẹ, pin bền, phù hợp sinh viên và dân văn phòng.',''),
(3, N'MacBook Air M3', 1, 2, 2, 33000000, 6, N'Sử dụng chip Apple M3 mới nhất, thiết kế sang trọng.',''),
(4, N'MSI Gaming GF63', 1, 5, 2, 27000000, 7, N'Laptop gaming tầm trung với hiệu năng cao và tản nhiệt tốt.',''),

-- Điện thoại
(5, N'Samsung Galaxy S24', 2, 1, 3, 28000000, 15, N'Flagship mạnh mẽ với camera AI và màn hình 120Hz.',''),
(6, N'iPhone 15 Pro', 2, 2, 3, 35000000, 12, N'Hiệu năng vượt trội, khung titan, chip A17 Pro.',''),

-- Tai nghe
(7, N'Logitech G Pro X Headset', 3, 6, 1, 3500000, 20, N'Tai nghe gaming cao cấp, âm thanh vòm 7.1.',''),
(8, N'Apple AirPods Pro 2', 3, 2, 2, 6000000, 15, N'Chống ồn chủ động, âm thanh sống động, sạc không dây.',''),
(9, N'Samsung Buds 2 Pro', 3, 1, 3, 4800000, 18, N'Tai nghe nhỏ gọn, pin tốt, kết nối mượt với thiết bị Galaxy.','');
GO

INSERT INTO HinhAnhSanPham (MaSP, DuongDan, IsChinh, ThuTu)
VALUES
(1, 'images/dellxps13.jpg', 1, 1),
(1, '', 0, 2),





