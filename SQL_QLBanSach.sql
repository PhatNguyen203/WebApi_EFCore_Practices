CREATE DATABASE db_QLBanSach;
GO

USE  db_QLBanSach;
GO

-- Create Tables
CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY IDENTITY(1,1),
    TaiKhoan NVARCHAR(50),
    MatKhau NVARCHAR(50),
    Email NVARCHAR(100),
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(20),
    GioiTinh NVARCHAR(10),
    NgaySinh DATE,
    HoTen NVARCHAR(100)
);

CREATE TABLE DonHang (
    MaDonHang INT PRIMARY KEY IDENTITY(1,1),
    NgayDat DATE,
    NgayGiao DATE,
    TinhTrangGH NVARCHAR(50),
    DaThanhToan BIT,
    KhachHang_Id INT,
    FOREIGN KEY (KhachHang_Id) REFERENCES KhachHang(MaKH)
);

CREATE TABLE ChuDe (
    MaChuDe INT PRIMARY KEY IDENTITY(1,1),
    TenChuDe NVARCHAR(100)
);

CREATE TABLE NhaXuatBan (
    MaNSX INT PRIMARY KEY IDENTITY(1,1),
    TenNSX NVARCHAR(100),
    DienThoai NVARCHAR(20),
    DiaChi NVARCHAR(255)
);

CREATE TABLE Sach (
    MaSach INT PRIMARY KEY IDENTITY(1,1),
    TenSach NVARCHAR(255),
    SoLuongTon INT,
    NgayCapNhat DATE,
    AnhBia NVARCHAR(255),
    MoTa NVARCHAR(MAX),
    GiaBan DECIMAL(10, 2),
    Chude_Id INT,
    NSX_Id INT,
    FOREIGN KEY (Chude_Id) REFERENCES ChuDe(MaChuDe),
    FOREIGN KEY (NSX_Id) REFERENCES NhaXuatBan(MaNSX)
);

CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY IDENTITY(1,1),
    TenTacGia NVARCHAR(100),
    DienThoai NVARCHAR(12),
    TieuSu NVARCHAR(MAX),
    DiaChi NVARCHAR(255)
);

CREATE TABLE DonHang_Sach (
    MaDonHang INT,
    MaSach INT,
    SoLuong INT,
    DonGia DECIMAL(10, 2),
    PRIMARY KEY (MaDonHang, MaSach),
    FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

CREATE TABLE ThamGia (
    MaTacGia INT,
    MaSach INT,
    VaiTro NVARCHAR(50),
    ViTri NVARCHAR(50),
    PRIMARY KEY (MaTacGia, MaSach),
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);


--Seeding Data
INSERT INTO KhachHang (TaiKhoan, MatKhau, Email, DiaChi, DienThoai, GioiTinh, NgaySinh, HoTen)
VALUES 
(N'KH01', N'123456', N'khach01@gmail.com', N'123 Lê Lợi, Quận 1', N'0909123456', N'Nam', '1990-01-01', N'Nguyễn Văn A'),
(N'kH02', N'abcdef', N'khach02@yahoo.com', N'456 Lê Văn Sỹ, Quận 3', N'0912345678', N'Nữ', '1995-06-15', N'Lê Thị B');

INSERT INTO ChuDe (TenChuDe)
VALUES 
(N'Tiểu thuyết'),
(N'Kỹ năng sống'),
(N'Lập trình'),
(N'Truyện tranh');

INSERT INTO NhaXuatBan (TenNSX, DienThoai, DiaChi)
VALUES 
(N'NXB Trẻ', N'02838212345', N'1 CMT8, TP.HCM'),
(N'NXB Kim Đồng', N'02838991234', N'2 Đinh Tiên Hoàng, Hà Nội');

INSERT INTO Sach (TenSach, SoLuongTon, NgayCapNhat, AnhBia, MoTa, GiaBan, Chude_Id, NSX_Id)
VALUES 
(N'Đắc Nhân Tâm', 100, '2023-01-01', N'dacnhantam.jpg', N'Sách kỹ năng sống kinh điển.', 95000, 2, 1),
(N'Lập Trình C# Cơ Bản', 50, '2023-03-10', N'laptrinhcpp.jpg', N'Hướng dẫn lập trình C# từ cơ bản.', 120000, 3, 1),
(N'Doraemon Tập 1', 200, '2022-10-20', N'doraemon1.jpg', N'Truyện tranh thiếu nhi nổi tiếng.', 25000, 4, 2);

INSERT INTO TacGia (TenTacGia, DienThoai, TieuSu, DiaChi)
VALUES 
(N'John Doe', N'0123456789', N'Tác giả nổi tiếng người Mỹ.', N'USA'),
(N'Nguyễn Văn D', N'0987654321', N'Giảng viên CNTT tại HCM.', N'TP.HCM'),
(N'Fujiko', N'0933999888', N'Tác giả truyện Doraemon.', N'Nhật Bản');

INSERT INTO ThamGia (MaTacGia, MaSach, VaiTro, ViTri)
VALUES 
(1, 1, N'Tác giả chính', N'Tác giả'),
(2, 2, N'Tác giả chính', N'Tác giả'),
(3, 3, N'Tác giả chính', N'Tác giả');

INSERT INTO DonHang (NgayDat, NgayGiao, TinhTrangGH, DaThanhToan, KhachHang_Id)
VALUES 
('2025-10-01', '2025-10-05', N'Đã giao', 1, 1),
('2025-10-10', NULL, N'Chưa giao', 0, 2);

INSERT INTO DonHang_Sach (MaDonHang, MaSach, SoLuong, DonGia)
VALUES 
(1, 1, 2, 95000),
(1, 2, 1, 120000),
(2, 3, 5, 25000);