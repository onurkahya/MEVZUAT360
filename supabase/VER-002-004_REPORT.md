# MEVZUAT360 – VER-001–004 çalışma raporu (28.12.2026)

- 5 tablo, 19 RLS politikası; kullanıcıca sağlanan kurulum kontrolleri doğrulandı.
- Canlı Supabase SQL rol testi: 18/18, geçici kayıtların geri alındığı doğrulandı. Gerçek Auth oturumu değil, veritabanı rolü/JWT claim simülasyonu.
- Resmî HTML: https://www.mevzuat.gov.tr/MevzuatMetin/yonetmelik/7.5.19819.htm
- Resmî PDF: https://mevzuat.gov.tr/File/GeneratePdf?mevzuatNo=19819&mevzuatTur=KurumVeKurulusYonetmeligi&mevzuatTertip=5
- MBS ücretsiz hizmet; toplu otomatik erişim izni teyit edilmedi. Tek seferlik manuel pilot alımı. Otomasyon kurulmadı.
- PDF ve HTML normal NFC + boşlukların çıkarılması ile 12.846 karakter tam eşleşti. 16 madde, 4 dipnot, 1 değişiklik tablosu; geçici madde/ek yok. Madde 9 TL simgesinin orijinal PNG görseli veri URL'si olarak korunmuştur; kaynakta bozuk HTTP bağlantısı tıklanabilir değildir, özgün adres data-original-href olarak saklanır.
- Çıktı HTML'inde sabit genişlik ve Word stilleri kaldırıldı; metin, tablo, superscript ve kaynak görsel korunur. Nihai okuma ekranı sonraki aşamada.
- Pilot Supabase kaydı gerçek ve aktif; sürüm 1 published, 18 bölüm kaydı (16 madde + dipnot grubu + değişiklik tablosu), 1 güncelleme geçmişi. 19.929 HTML karakteri, 14.986 kaynak metni karakteri.
- SHA-256: c84302cbf0889acb1d3060135053c05e7f86997d7a2876fc80e5e92b6f1d455a; veritabanında yeniden hesaplanan özet eşleşti.
- Anonim rol pilot metnini ve 18 bölümü okudu. Mükerrer kaynak kimliği engellendi. 500.000 karakterli metin kayıpsız saklandı, geçici kayıt geri alındı.
- Offline olumsuz testler: kayıp HTML, kesilmiş metin, zararlı script; üçü de SQL üretmeden durdu. Gerçek veritabanı bağlantı kesintisi testi yapılmadı. Nihai arayüzde XSS testi yapılmadı; SQL hash doğrulaması pilot aktarımında var, genel şema düzeyinde sadece hash formatı ve yayın tarihi kuralları var. Gelecekte tüm yayınlamalarda güvenli aktarım yolunun zorunlu hale getirilmesi önerilir.
- Fıkra/bentler HTML metninde korunmuştur; iç içe alt paragraf JSON ayrıştırması yapılmadı. Genel amaçlı diğer mevzuat aktarımı için pilot yapısına özgü kontroller uyarlanmalıdır.
- VER-001_schema.sql yalnızca boş şemada bir kez çalıştırılır; canlı kurulumda tekrar çalıştırılmamalıdır.
- VER-003_pilot.sql başarılı çalıştırıldı; tekrar çalıştırılmamalıdır; kaynak kimliği mükerrer girişe karşı benzersizdir.
- VER-004 test sorgusu: https://supabase.com/dashboard/project/vshpqrhwpfyslgxammca/sql/bbc8f511-0b85-4ce5-9e67-d8721bd4f2cf
- ANA-003 nihai kapanış için kullanıcı onayı gerekir. 03. aşamaya geçilmedi.
