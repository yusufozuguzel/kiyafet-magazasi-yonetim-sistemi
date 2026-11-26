# Kıyafet Mağazası Yönetim Sistemi

Bu proje, üniversite veritabanı dersi kapsamında geliştirilen bir kıyafet mağazası yönetim sistemidir. Uygulama; ürün, stok, satış, müşteri ve sistem kayıt süreçlerini SQL Server veritabanı üzerinde yöneten bir C# Windows Forms masaüstü çözümü olarak tasarlanmıştır.

## Teknolojiler

- C# Windows Forms
- .NET 8
- SQL Server
- Microsoft.Data.SqlClient
- ClosedXML

## Kurulum Adımları

1. `Database/` klasöründeki `.sql` dosyalarını numara sırasıyla SQL Server Management Studio (SSMS) üzerinden çalıştırın: önce `01_CreateDatabase.sql`, ardından `02_CreateTables.sql` (ve eklendikçe `03` -> `06` sırasıyla).
2. `Application/` klasörü altındaki `.sln` dosyasını Visual Studio ile açın.
3. `Application/KiyafetMagazasi/appsettings.example.json` dosyasını aynı klasöre `appsettings.local.json` olarak kopyalayın ve bağlantı metnindeki `Server=` kısmını kendi SQL Server sunucu adınıza göre düzenleyin.

## Ekip Kuralları

- `main` dalına doğrudan çalışma yapılmaz; herkes kendi çalışma dalında (`branch`) geliştirme yapar.
- Veritabanı şeması (`Database/02_CreateTables.sql`) sadece grup kararıyla değiştirilir.
- Aynı `.Designer.cs` veya form dosyasını iki kişi aynı anda düzenlemez.
- Her SQL nesnesi ilgili `.sql` dosyasına yazılır; SSMS'te elle yapılan değişiklikler repoya işlenmeden bırakılmaz.
- Metin verisi eklerken `NVARCHAR` alanlar için mutlaka `N'...'` öneki kullanılır.

## Görev Dağılımı

| Modül | Sorumlu | Kapsam |
| :--- | :--- | :--- |
| | | |
| | | |
| | | |
| | | |

## Durum

### Yapılacak
- 

### Yapılıyor
- 

### Bitti
- İlk proje yapısı kuruldu.
