-- 02_CreateTables.sql : Tüm tabloları, ilişkileri ve kısıtları oluşturur
USE KiyafetMagazasi;
GO

CREATE TABLE Kategoriler (
    KategoriID   INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAdi  NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Urunler (
    UrunID       INT IDENTITY(1,1) PRIMARY KEY,
    UrunAdi      NVARCHAR(100) NOT NULL,
    KategoriID   INT NOT NULL,
    Beden        NVARCHAR(10),
    Renk         NVARCHAR(30),
    AlisFiyati   DECIMAL(10,2) NOT NULL,
    SatisFiyati  DECIMAL(10,2) NOT NULL,
    Stok         INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Urunler_Kategoriler FOREIGN KEY (KategoriID) REFERENCES Kategoriler(KategoriID),
    CONSTRAINT CK_Urunler_Stok  CHECK (Stok >= 0),
    CONSTRAINT CK_Urunler_Fiyat CHECK (AlisFiyati >= 0 AND SatisFiyati >= 0)
);
CREATE INDEX IX_Urunler_UrunAdi ON Urunler(UrunAdi);

CREATE TABLE Personeller (
    PersonelID     INT IDENTITY(1,1) PRIMARY KEY,
    Ad             NVARCHAR(50) NOT NULL,
    Soyad          NVARCHAR(50) NOT NULL,
    Unvan          NVARCHAR(50),
    Telefon        NVARCHAR(15),
    Maas           DECIMAL(10,2) CHECK (Maas >= 0),
    IseGirisTarihi DATE NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    Ad        NVARCHAR(50) NOT NULL,
    Soyad     NVARCHAR(50) NOT NULL,
    Telefon   NVARCHAR(15),
    Email     NVARCHAR(100)
);
CREATE INDEX IX_Musteriler_SoyadAd ON Musteriler(Soyad, Ad);

CREATE TABLE Satislar (
    SatisID     INT IDENTITY(1,1) PRIMARY KEY,
    MusteriID   INT NULL,                        -- üyeliksiz satışa izin
    PersonelID  INT NOT NULL,
    SatisTarihi DATETIME NOT NULL DEFAULT GETDATE(),
    ToplamTutar DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_Satislar_Musteriler  FOREIGN KEY (MusteriID)  REFERENCES Musteriler(MusteriID),
    CONSTRAINT FK_Satislar_Personeller FOREIGN KEY (PersonelID) REFERENCES Personeller(PersonelID),
    CONSTRAINT CK_Satislar_Toplam CHECK (ToplamTutar >= 0)
);
CREATE INDEX IX_Satislar_Tarih ON Satislar(SatisTarihi);

CREATE TABLE SatisDetaylari (
    SatisDetayID INT IDENTITY(1,1) PRIMARY KEY,
    SatisID      INT NOT NULL,
    UrunID       INT NOT NULL,
    Adet         INT NOT NULL,
    BirimFiyat   DECIMAL(10,2) NOT NULL,         -- satış anındaki fiyat
    CONSTRAINT FK_Detay_Satislar FOREIGN KEY (SatisID) REFERENCES Satislar(SatisID),
    CONSTRAINT FK_Detay_Urunler  FOREIGN KEY (UrunID)  REFERENCES Urunler(UrunID),
    CONSTRAINT CK_Detay_Adet  CHECK (Adet > 0),
    CONSTRAINT CK_Detay_Fiyat CHECK (BirimFiyat >= 0),
    CONSTRAINT UQ_Detay_SatisUrun UNIQUE (SatisID, UrunID)
);
CREATE INDEX IX_Detay_UrunID ON SatisDetaylari(UrunID);

CREATE TABLE Kullanicilar (
    KullaniciID  INT IDENTITY(1,1) PRIMARY KEY,
    KullaniciAdi NVARCHAR(50) NOT NULL UNIQUE,
    SifreHash    VARCHAR(255) NOT NULL,          -- "iterasyon.salt.hash"
    IsAdmin      BIT NOT NULL DEFAULT 0,
    AktifMi      BIT NOT NULL DEFAULT 1,
    PersonelID   INT NULL,
    CONSTRAINT FK_Kullanicilar_Personeller FOREIGN KEY (PersonelID) REFERENCES Personeller(PersonelID)
);

CREATE TABLE KullaniciYetkileri (
    YetkiID     INT IDENTITY(1,1) PRIMARY KEY,
    KullaniciID INT NOT NULL,
    ModulAdi    NVARCHAR(50) NOT NULL,
    Okuma       BIT NOT NULL DEFAULT 0,
    Ekleme      BIT NOT NULL DEFAULT 0,
    Guncelleme  BIT NOT NULL DEFAULT 0,
    Silme       BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Yetki_Kullanicilar FOREIGN KEY (KullaniciID) REFERENCES Kullanicilar(KullaniciID),
    CONSTRAINT UQ_Yetki UNIQUE (KullaniciID, ModulAdi),
    CONSTRAINT CK_Yetki_Modul CHECK (ModulAdi IN
        (N'Urunler', N'Satislar', N'Personeller', N'Musteriler', N'Raporlar'))
);

-- Arşiv ve log tablolarında bilinçli olarak FK yok: ürün silinse de kayıt yaşamalı
CREATE TABLE SilinmisUrunler (
    SilinmisID       INT IDENTITY(1,1) PRIMARY KEY,
    UrunID           INT NOT NULL,
    UrunAdi          NVARCHAR(100),
    KategoriID       INT,
    Beden            NVARCHAR(10),
    Renk             NVARCHAR(30),
    AlisFiyati       DECIMAL(10,2),
    SatisFiyati      DECIMAL(10,2),
    Stok             INT,
    SilinmeTarihi    DATETIME NOT NULL DEFAULT GETDATE(),
    SilenKullaniciID INT NULL
);

CREATE TABLE UrunIslemLoglari (
    LogID        INT IDENTITY(1,1) PRIMARY KEY,
    UrunID       INT NOT NULL,
    EskiUrunAdi  NVARCHAR(100),
    YeniUrunAdi  NVARCHAR(100),
    EskiFiyat    DECIMAL(10,2),
    YeniFiyat    DECIMAL(10,2),
    EskiStok     INT,
    YeniStok     INT,
    IslemTarihi  DATETIME NOT NULL DEFAULT GETDATE(),
    KullaniciID  INT NULL
);
GO
