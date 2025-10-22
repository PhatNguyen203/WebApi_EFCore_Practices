CREATE DATABASE cybersoft_shop

USE cybersoft_shop;
GO

-- Create Tables

CREATE TABLE LoaiSanPham (
    MaLoaiSP INT PRIMARY KEY IDENTITY(1,1),
    TenLoaiSP NVARCHAR(100) NOT NULL
);

CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY IDENTITY(1,1),
    TenSanPham NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(250),
    Gia DECIMAL(18,2) NOT NULL,
    LoaiSP_Id INT NULL
);

CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY IDENTITY(1,1),
    Ten NVARCHAR(100) NOT NULL,
    Ho NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255),
    EMail NVARCHAR(100),
    SoDT VARCHAR(12)
);

CREATE TABLE HoaDon (
    MaHoaDon INT PRIMARY KEY IDENTITY(1,1),
    NgayMua DATETIME NOT NULL,
    KhachHang_Id INT NULL
);

CREATE TABLE SanPham_HoaDon (
    MaHoaDon INT NOT NULL,
    MaSP INT NOT NULL,
    SoLuong INT,
    GiaBan DECIMAL(18,2),
    PRIMARY KEY (MaHoaDon, MaSP),
    CONSTRAINT FK_HoaDon_SPH FOREIGN KEY (MaHoaDon)
        REFERENCES HoaDon(MaHoaDon)
        ON DELETE CASCADE,
    CONSTRAINT FK_SanPham_SPH FOREIGN KEY (MaSP)
        REFERENCES SanPham(MaSP)
        ON DELETE CASCADE
);


-- Add constraints

ALTER TABLE SanPham
ADD CONSTRAINT FK_LoaiSanPham
FOREIGN KEY (LoaiSP_Id)
REFERENCES LoaiSanPham(MaLoaiSP)
ON DELETE SET NULL;

ALTER TABLE HoaDon
ADD CONSTRAINT FK_KhachHang_HoaDon
FOREIGN KEY (KhachHang_Id)
REFERENCES KhachHang(MaKH)
ON DELETE SET NULL;

--Seeding Data
INSERT INTO LoaiSanPham (TenLoaiSP) VALUES
(N'Điện thoại'),
(N'Máy tính bảng'),
(N'Laptop');

INSERT INTO SanPham (TenSanPham, MoTa, Gia, LoaiSP_Id) VALUES
(N'iPhone 17', N'Điện thoại Apple mới nhất', 29990000, 1),
(N'iPad Pro', N'Máy tính bảng màn hình lớn', 24990000, 2),
(N'Dell XPS 13', N'Laptop cao cấp của Dell', 32990000, 3),
(N'Samsung Galaxy S25', N'Flagship của Samsung', 22990000, 1);

INSERT INTO KhachHang (Ten, Ho, DiaChi, EMail, SoDT) VALUES
(N'Phát', N'Nguyễn', N'123 Lê Lợi, Quận 1', N'an.nguyen@example.com', '0909123456'),
(N'Văn Bình', N'Trần', N'456 Điện Biên Phủ, Quận 5', N'tran.binh@example.com', '0911222333'),
(N'Minh Cường', N'Lê', N'789 Lê Văn Sỹ, Quận 3', NULL, NULL);

INSERT INTO HoaDon (NgayMua, KhachHang_Id) VALUES
(GETDATE(), 1),
(GETDATE(), 2),
(GETDATE(), 3),
(GETDATE(), 1);

INSERT INTO SanPham_HoaDon (MaHoaDon, MaSP, SoLuong, GiaBan) VALUES
(1, 1, 1, 29990000),  
(4, 4, 2, 22990000), 
(3, 2, 1, 24990000),
(2, 3, 1, 32990000);



