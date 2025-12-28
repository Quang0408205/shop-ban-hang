
-- --------------------------------------------------
-- Entity Designer DDL Script for SQL Server 2005, 2008, 2012 and Azure
-- --------------------------------------------------
-- Date Created: 12/19/2025 11:01:16
-- Generated from EDMX file: C:\Users\Quang\Desktop\Đ\Đ\Shop\Models\shopBanHang.edmx
-- --------------------------------------------------

SET QUOTED_IDENTIFIER OFF;
GO
USE [ql_banhang];
GO
IF SCHEMA_ID(N'dbo') IS NULL EXECUTE(N'CREATE SCHEMA [dbo]');
GO

-- --------------------------------------------------
-- Dropping existing FOREIGN KEY constraints
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[FK__BaoHanh__MaSP__440B1D61]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[BaoHanh] DROP CONSTRAINT [FK__BaoHanh__MaSP__440B1D61];
GO
IF OBJECT_ID(N'[dbo].[FK__HinhAnhSan__MaSP__5535A963]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[HinhAnhSanPham] DROP CONSTRAINT [FK__HinhAnhSan__MaSP__5535A963];
GO
IF OBJECT_ID(N'[dbo].[FK__HoaDon__serId__5070F446]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[HoaDon] DROP CONSTRAINT [FK__HoaDon__serId__5070F446];
GO
IF OBJECT_ID(N'[dbo].[FK__SanPham__MaKho__412EB0B6]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SanPham] DROP CONSTRAINT [FK__SanPham__MaKho__412EB0B6];
GO
IF OBJECT_ID(N'[dbo].[FK__SanPham__MaLoai__3F466844]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SanPham] DROP CONSTRAINT [FK__SanPham__MaLoai__3F466844];
GO
IF OBJECT_ID(N'[dbo].[FK__SanPham__MaNCC__403A8C7D]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SanPham] DROP CONSTRAINT [FK__SanPham__MaNCC__403A8C7D];
GO
IF OBJECT_ID(N'[dbo].[FK_ChiTietHoaDon_HoaDon]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ChiTietHoaDon] DROP CONSTRAINT [FK_ChiTietHoaDon_HoaDon];
GO
IF OBJECT_ID(N'[dbo].[FK_Masp]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ChiTietHoaDon] DROP CONSTRAINT [FK_Masp];
GO
IF OBJECT_ID(N'[dbo].[FK_ThanhToan_HoaDon]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ThanhToan] DROP CONSTRAINT [FK_ThanhToan_HoaDon];
GO

-- --------------------------------------------------
-- Dropping existing tables
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[BaoHanh]', 'U') IS NOT NULL
    DROP TABLE [dbo].[BaoHanh];
GO
IF OBJECT_ID(N'[dbo].[ChiTietHoaDon]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ChiTietHoaDon];
GO
IF OBJECT_ID(N'[dbo].[HinhAnhSanPham]', 'U') IS NOT NULL
    DROP TABLE [dbo].[HinhAnhSanPham];
GO
IF OBJECT_ID(N'[dbo].[HoaDon]', 'U') IS NOT NULL
    DROP TABLE [dbo].[HoaDon];
GO
IF OBJECT_ID(N'[dbo].[Kho]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Kho];
GO
IF OBJECT_ID(N'[dbo].[LoaiSanPham]', 'U') IS NOT NULL
    DROP TABLE [dbo].[LoaiSanPham];
GO
IF OBJECT_ID(N'[dbo].[NhaCungCap]', 'U') IS NOT NULL
    DROP TABLE [dbo].[NhaCungCap];
GO
IF OBJECT_ID(N'[dbo].[SanPham]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SanPham];
GO
IF OBJECT_ID(N'[dbo].[ThanhToan]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ThanhToan];
GO
IF OBJECT_ID(N'[dbo].[users]', 'U') IS NOT NULL
    DROP TABLE [dbo].[users];
GO

-- --------------------------------------------------
-- Creating all tables
-- --------------------------------------------------

-- Creating table 'BaoHanh'
CREATE TABLE [dbo].[BaoHanh] (
    [MaBH] int  NOT NULL,
    [MaSP] int  NULL,
    [ThoiHan] int  NULL,
    [DieuKien] nvarchar(200)  NULL
);
GO

-- Creating table 'ChiTietHoaDon'
CREATE TABLE [dbo].[ChiTietHoaDon] (
    [MaHD] int  NOT NULL,
    [MaSP] int  NOT NULL,
    [SoLuong] int  NULL,
    [DonGia] decimal(18,2)  NULL
);
GO

-- Creating table 'HinhAnhSanPham'
CREATE TABLE [dbo].[HinhAnhSanPham] (
    [MaHinh] int IDENTITY(1,1) NOT NULL,
    [MaSP] int  NOT NULL,
    [DuongDan] nvarchar(255)  NOT NULL,
    [IsChinh] bit  NULL,
    [ThuTu] int  NULL
);
GO

-- Creating table 'HoaDon'
CREATE TABLE [dbo].[HoaDon] (
    [MaHD] int IDENTITY(1,1) NOT NULL,
    [serId] int  NULL,
    [NgayLap] datetime  NOT NULL,
    [TongTien] decimal(18,2)  NULL,
    [TenNguoiNhan] nvarchar(100)  NULL,
    [DiaChiGiaoHang] nvarchar(255)  NULL,
    [SoDienThoai] nvarchar(20)  NULL,
    [Ghichu] nvarchar(1000)  NULL
);
GO

-- Creating table 'Kho'
CREATE TABLE [dbo].[Kho] (
    [MaKho] int  NOT NULL,
    [TenKho] nvarchar(100)  NOT NULL,
    [DiaChi] nvarchar(200)  NULL
);
GO

-- Creating table 'LoaiSanPham'
CREATE TABLE [dbo].[LoaiSanPham] (
    [MaLoai] int  NOT NULL,
    [TenLoai] nvarchar(100)  NOT NULL
);
GO

-- Creating table 'NhaCungCap'
CREATE TABLE [dbo].[NhaCungCap] (
    [MaNCC] int  NOT NULL,
    [TenNCC] nvarchar(100)  NOT NULL,
    [DiaChi] nvarchar(200)  NULL,
    [SDT] nvarchar(15)  NULL,
    [Email] nvarchar(100)  NULL
);
GO

-- Creating table 'SanPham'
CREATE TABLE [dbo].[SanPham] (
    [MaSP] int  NOT NULL,
    [TenSP] nvarchar(100)  NULL,
    [MaLoai] int  NULL,
    [MaNCC] int  NULL,
    [MaKho] int  NULL,
    [DonGia] float  NULL,
    [SoLuong] int  NULL,
    [MoTa] nvarchar(max)  NULL
);
GO

-- Creating table 'ThanhToan'
CREATE TABLE [dbo].[ThanhToan] (
    [MaTT] int  NOT NULL,
    [MaHD] int  NULL,
    [HinhThuc] nvarchar(50)  NULL,
    [NgayTT] datetime  NOT NULL,
    [SoTien] decimal(18,2)  NULL
);
GO

-- Creating table 'users'
CREATE TABLE [dbo].[users] (
    [SerId] int IDENTITY(1,1) NOT NULL,
    [Username] nvarchar(100)  NOT NULL,
    [PasswordHash] nvarchar(255)  NOT NULL,
    [Role] nvarchar(50)  NULL,
    [FullName] nvarchar(150)  NULL,
    [Email] nvarchar(100)  NULL,
    [Phone] nvarchar(20)  NULL,
    [DiaChi] nvarchar(255)  NULL,
    [IsActive] bit  NULL,
    [CreatedAt] datetime  NULL
);
GO

-- --------------------------------------------------
-- Creating all PRIMARY KEY constraints
-- --------------------------------------------------

-- Creating primary key on [MaBH] in table 'BaoHanh'
ALTER TABLE [dbo].[BaoHanh]
ADD CONSTRAINT [PK_BaoHanh]
    PRIMARY KEY CLUSTERED ([MaBH] ASC);
GO

-- Creating primary key on [MaHD], [MaSP] in table 'ChiTietHoaDon'
ALTER TABLE [dbo].[ChiTietHoaDon]
ADD CONSTRAINT [PK_ChiTietHoaDon]
    PRIMARY KEY CLUSTERED ([MaHD], [MaSP] ASC);
GO

-- Creating primary key on [MaHinh] in table 'HinhAnhSanPham'
ALTER TABLE [dbo].[HinhAnhSanPham]
ADD CONSTRAINT [PK_HinhAnhSanPham]
    PRIMARY KEY CLUSTERED ([MaHinh] ASC);
GO

-- Creating primary key on [MaHD] in table 'HoaDon'
ALTER TABLE [dbo].[HoaDon]
ADD CONSTRAINT [PK_HoaDon]
    PRIMARY KEY CLUSTERED ([MaHD] ASC);
GO

-- Creating primary key on [MaKho] in table 'Kho'
ALTER TABLE [dbo].[Kho]
ADD CONSTRAINT [PK_Kho]
    PRIMARY KEY CLUSTERED ([MaKho] ASC);
GO

-- Creating primary key on [MaLoai] in table 'LoaiSanPham'
ALTER TABLE [dbo].[LoaiSanPham]
ADD CONSTRAINT [PK_LoaiSanPham]
    PRIMARY KEY CLUSTERED ([MaLoai] ASC);
GO

-- Creating primary key on [MaNCC] in table 'NhaCungCap'
ALTER TABLE [dbo].[NhaCungCap]
ADD CONSTRAINT [PK_NhaCungCap]
    PRIMARY KEY CLUSTERED ([MaNCC] ASC);
GO

-- Creating primary key on [MaSP] in table 'SanPham'
ALTER TABLE [dbo].[SanPham]
ADD CONSTRAINT [PK_SanPham]
    PRIMARY KEY CLUSTERED ([MaSP] ASC);
GO

-- Creating primary key on [MaTT] in table 'ThanhToan'
ALTER TABLE [dbo].[ThanhToan]
ADD CONSTRAINT [PK_ThanhToan]
    PRIMARY KEY CLUSTERED ([MaTT] ASC);
GO

-- Creating primary key on [SerId] in table 'users'
ALTER TABLE [dbo].[users]
ADD CONSTRAINT [PK_users]
    PRIMARY KEY CLUSTERED ([SerId] ASC);
GO

-- --------------------------------------------------
-- Creating all FOREIGN KEY constraints
-- --------------------------------------------------

-- Creating foreign key on [MaSP] in table 'BaoHanh'
ALTER TABLE [dbo].[BaoHanh]
ADD CONSTRAINT [FK__BaoHanh__MaSP__440B1D61]
    FOREIGN KEY ([MaSP])
    REFERENCES [dbo].[SanPham]
        ([MaSP])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__BaoHanh__MaSP__440B1D61'
CREATE INDEX [IX_FK__BaoHanh__MaSP__440B1D61]
ON [dbo].[BaoHanh]
    ([MaSP]);
GO

-- Creating foreign key on [MaHD] in table 'ChiTietHoaDon'
ALTER TABLE [dbo].[ChiTietHoaDon]
ADD CONSTRAINT [FK_ChiTietHoaDon_HoaDon]
    FOREIGN KEY ([MaHD])
    REFERENCES [dbo].[HoaDon]
        ([MaHD])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating foreign key on [MaSP] in table 'ChiTietHoaDon'
ALTER TABLE [dbo].[ChiTietHoaDon]
ADD CONSTRAINT [FK_Masp]
    FOREIGN KEY ([MaSP])
    REFERENCES [dbo].[SanPham]
        ([MaSP])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_Masp'
CREATE INDEX [IX_FK_Masp]
ON [dbo].[ChiTietHoaDon]
    ([MaSP]);
GO

-- Creating foreign key on [MaSP] in table 'HinhAnhSanPham'
ALTER TABLE [dbo].[HinhAnhSanPham]
ADD CONSTRAINT [FK__HinhAnhSan__MaSP__5535A963]
    FOREIGN KEY ([MaSP])
    REFERENCES [dbo].[SanPham]
        ([MaSP])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__HinhAnhSan__MaSP__5535A963'
CREATE INDEX [IX_FK__HinhAnhSan__MaSP__5535A963]
ON [dbo].[HinhAnhSanPham]
    ([MaSP]);
GO

-- Creating foreign key on [serId] in table 'HoaDon'
ALTER TABLE [dbo].[HoaDon]
ADD CONSTRAINT [FK__HoaDon__serId__5070F446]
    FOREIGN KEY ([serId])
    REFERENCES [dbo].[users]
        ([SerId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__HoaDon__serId__5070F446'
CREATE INDEX [IX_FK__HoaDon__serId__5070F446]
ON [dbo].[HoaDon]
    ([serId]);
GO

-- Creating foreign key on [MaHD] in table 'ThanhToan'
ALTER TABLE [dbo].[ThanhToan]
ADD CONSTRAINT [FK_ThanhToan_HoaDon]
    FOREIGN KEY ([MaHD])
    REFERENCES [dbo].[HoaDon]
        ([MaHD])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ThanhToan_HoaDon'
CREATE INDEX [IX_FK_ThanhToan_HoaDon]
ON [dbo].[ThanhToan]
    ([MaHD]);
GO

-- Creating foreign key on [MaKho] in table 'SanPham'
ALTER TABLE [dbo].[SanPham]
ADD CONSTRAINT [FK__SanPham__MaKho__412EB0B6]
    FOREIGN KEY ([MaKho])
    REFERENCES [dbo].[Kho]
        ([MaKho])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__SanPham__MaKho__412EB0B6'
CREATE INDEX [IX_FK__SanPham__MaKho__412EB0B6]
ON [dbo].[SanPham]
    ([MaKho]);
GO

-- Creating foreign key on [MaLoai] in table 'SanPham'
ALTER TABLE [dbo].[SanPham]
ADD CONSTRAINT [FK__SanPham__MaLoai__3F466844]
    FOREIGN KEY ([MaLoai])
    REFERENCES [dbo].[LoaiSanPham]
        ([MaLoai])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__SanPham__MaLoai__3F466844'
CREATE INDEX [IX_FK__SanPham__MaLoai__3F466844]
ON [dbo].[SanPham]
    ([MaLoai]);
GO

-- Creating foreign key on [MaNCC] in table 'SanPham'
ALTER TABLE [dbo].[SanPham]
ADD CONSTRAINT [FK__SanPham__MaNCC__403A8C7D]
    FOREIGN KEY ([MaNCC])
    REFERENCES [dbo].[NhaCungCap]
        ([MaNCC])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__SanPham__MaNCC__403A8C7D'
CREATE INDEX [IX_FK__SanPham__MaNCC__403A8C7D]
ON [dbo].[SanPham]
    ([MaNCC]);
GO

-- --------------------------------------------------
-- Script has ended
-- --------------------------------------------------