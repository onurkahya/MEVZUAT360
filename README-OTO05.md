# MEVZUAT360 OTO-05 | geliştirme taslağı
30.12.2026 — Canlıya uygulanmadı.

## Onaylı kararlar
- Aylık kontrol: her ayın 1'i saat 03.15 (Europe/Istanbul), yönetici tarafından değiştirilebilir.
- Manuel: her mevzuat için “Şimdi Güncelle”; aylık kontrolü beklemek gerekmez.
- Aynı mevzuat için manuel/zamanlanmış ortak süreli kilit.
- Otomatik tespit, yönetici onaylı yayın. Mevcut 30 dakikalık yayın doğrulaması kaldırılmadı; otomatik aday bildirimi üzerinden mevzuat seçilir, manuel olarak yeniden doğrulanır, karşılaştırılır ve yönetici onaylarsa yayımlanır.
- Yönetici ekranı içi bildirim; e-posta yok. Okuyucu ekranı değiştirilmedi.
- Pilot üst sınırı 1 aktif mevzuat. Kaynak erişim şartları ve ölçek kapasitesi doğrulanmadan geniş tarama açılmaz.

## Dosyalar
- OTO05-schema.sql: Kuyruk, ortak kilitler, ayarlar, bildirimler ve sınırlı RPC'ler. Varsayılan etkin değil.
- OTO05-scheduler-disabled.sql: Cron ve pg_net kurulum taslağı. Cron tick dakikada bir çalışır fakat ayarlar etkinleştirilmedikçe kaynak isteği göndermez.
- OTO05-preflight-tests.sql: Canlıya dokunmadan önce staging üzerinde uygulanacak SQL kontrolleri. Test verisi commit edilmez.
- yon-check.ts: Manuel kaynak kontrolünün mevcut doğrulaması korunur; ortak süreli kilit eklenir.
- oto-check.ts: Zamanlanmış sunucu işlevi. Tek kullanımlık rastgele görev belirteci DB'de doğrulanır; sabit hizmet anahtarı GitHub'da veya pg_net istek gövdesinde bulunmaz.
- YON05.html: Onaylı YON04 (main 51413a0e05d52fcd0dfa2bdad39ba244943af17e) temel alınmıştır. Mevcut şifre kurtarma ve manuel yayın işlevleri korunur. Aktif mevzuat, tarih, bekleyen aday, geçmiş ve takvim ayarı bölümleri eklenmiştir.

## Kontrollü uygulama sırası
1. Onaylı main'den ayrı oto-05-preview dalı. Kod incelemesi. GitHub 403 giderilmeden main üzerine yazılmaz.
2. Canlı şema ile migration karşılaştırılır; staging üzerinde SQL ve RLS testleri uygulanır. Uygun ücretsiz staging yoksa değişiklikler canlıda uygulanmadan önce ayrı güvenli test yöntemi belirlenir.
3. Başlangıçta disabled ve deployment_ready=false. Önce şema; sonra manuel yon-check yeni sürümü deploy edilir ve eski işlevle eşdeğer davranış test edilir.
4. Yeni oto-check ayrı Edge Function (yalnızca bu yeni işlev için gateway JWT doğrulaması kapalı; rastgele, kısa ömürlü, tek kullanımlık görev nonce'si DB RPC ile zorunlu). İstemci kodunda servis rolü anahtarı yok. Herhangi bir geçerli görev belirteci olmadan kaynak erişimi ve kayıt yapılamamalı. Gateway/429 saldırı maliyeti yönünden test edilmelidir.
5. Cron kurulur; ayarlar kapalı kalır. SQL kontrolleri; anonim doğrulama, eşzamanlılık, sonlandırma, SHA-256 ve hata testleri tamamlanır. Pilot kontrollü gerçek zamanlı test yalnızca resmî kaynak koşulları doğrulandıktan sonra.
6. Yönetici ekranı ön izlemesi YON05.html, şifresiz okuyucu aynen kalır. Tarayıcı ve mobil testleri yapılır.
7. Kaynak erişim koşulları ve proje durumu doğrulanır; pilot hazır işareti güvenilir SQL operatörü tarafından verilir. Yönetici yalnızca bundan sonra otomatik kontrolü etkinleştirebilir. 25–100/1000 kapasitesi ayrıca ölçülür.
8. Mevcut yon_publish manuel onay kuralı aynen kalır. Otomatik yayın RPC'si yoktur.

## Kontrol sınırları
- Bu paket geliştirme taslağıdır; SQL çalıştırılmadı, Deno çalışma zamanı ve gerçek Edge Function bağlantısı test edilmedi, tarayıcı testi yapılmadı.
- JavaScript sözdizimi (TypeScript tipleri çıkarıldıktan sonra), CSP hash'leri ve yerel statik güvenlik kontrolleri geçti. Tip denetimi, SQL runtime, RLS, gerçek Cron ve resmî kaynak erişim testi açık.
- Supabase ücretsiz projede duraklatma riski vardır; geniş otomatik çalışma açılmadan kaynak şartları, kota ve proje durumu kontrol edilmelidir.
- Aynı mevzuat için en fazla bir çalışma; bekleyen kayıtlar birer birer işlenir. Kaynak erişim koşulları veri kaynağının ücretsiz görüntülenebilir olmasından ayrı doğrulanmalıdır.
- GitHub bağlantısı 403 (Resource not accessible by integration) döndürdü. Bu nedenle hiçbir commit/deploy yapılmadı; canlı veriler ve mevcut okuyucu değişmedi.
