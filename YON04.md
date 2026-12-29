# MEVZUAT360 · 04 geliştirme ön izlemesi
29.12.2026 • Başlangıç sürümü v0.2.8 • Canlı kurulum yapılmadı.

## Kurulum kararı
YON04.sql mevcut 19 RLS politikasını korur. authenticated rolünün dört tabloya doğrudan yazma iznini kaldırmayı önerir. Yönetici de yalnızca doğrulanan işlevlerle yazabilir. Diğer yazma istemcileri etkilenebilir. Onaydan önce uygulamayın. Önce izole veritabanında deneyin. Yayımlanmış kayıtta numara ve kaynak kilitlidir. Kimlik düzeltmesi ayrı bir kaynak doğrulaması gerektirir. Yeni kayıt ilk yayından sonra elle aktifleştirilir.

## Hesap
1. Supabase projesinde Authentication → Users → Add user → Create new user yolunu açın. Kendi e-postanızı ve yalnızca orada girdiğiniz benzersiz şifreyi kullanın. E-postayı doğrulayın.
2. Proje sahibi doğrulanmış hesabın UID değerini ve e-postasını kontrol eder. Yalnızca açık atama onayından sonra SQL Editor içinde aşağıdaki sorgudaki yer tutucuyu gerçek UID ile değiştirir.
   
       insert into public.admin_users(user_id)
       select id from auth.users where id='UID'::uuid and email_confirmed_at is not null
       on conflict(user_id) do update set enabled=true;

3. Kurtarma için Authentication → Users üzerinden parola kurtarma e-postası ve izinli bir parola değiştirme sayfası gerekir. Kurtarma dönüş ekranı henüz kurulmadı. Şifre veya anahtar sohbetten gönderilmez.

## Test ve dağıtım
Aynı dizinde Node 24 ile `node YON04-test.cjs` komutunu çalıştırın. Bu test sahte DOM ve ağ yanıtları kullanır. YON04.html ayrıca içerik güvenlik ilkesi için satır içi stil ve betik özetleri içerir. İçeriği değiştirirseniz özetleri yenileyin.

Onaydan sonra test projesinde SQL'i uygulayın. yon-check.ts dosyası Supabase Edge Functions altında yon-check/index.ts olarak tasarlandı. Kullanıcı belirteci işlev içinde doğrulanır. Sunucu anahtarını tarayıcıya aktarmayın. İzinli web kökenini ve HTML içindeki proje adresini test ortamına göre ayarlayın. Yönetici ekranı için ayrı bir güvenilir köken tercih edin. Canlı Pages dağıtımı yapılmadı.

Güncelle komutu sunucudan yönlendirmesiz HTTPS ile kaynak ister. Kaynak reddedilirse eski metin korunur. Manuel alternatif olarak resmî HTM ile PDF karşılaştırılıp aynı doğrulayıcıdan geçirilmelidir. Elle doğrudan yayın yapılmamalıdır. Dosya kabulü henüz uygulanmadı.

## Test kaydı ve açık işler
- Canlı SQL rol simülasyonunda anonim rol bir aktif kayıt okudu. Ekleme, düzenleme ve silme izinleri yoktu. Pilot tam HTML SHA-256 değeri eşleşti.
- authenticated rolü kullanıcı kimliği olmadan yönetici sayılmadı. Geçmiş görünmedi. Ekleme engellendi, güncelleme sıfır satır etkiledi. İşlem geri alındı. Silme komutu denenmedi.
- Gerçek Auth hesabı ve etkin yönetici sayısı sıfır. Gerçek oturum, parola kurtarma, cihaz, XSS tarayıcı testi, Edge bağımlılıkları, kaynak ayrıştırma, SQL kurulumu, arşiv, eşzamanlı yayın ve kesinti testleri bekliyor.
- Pilot kayıt v1, 16 madde, dipnotlar ve değişiklik tablosu içeriyor. Kayıtlı son satır 30.01.2026 / 33153. Resmî kaynağın güncelliği yeniden doğrulanmadı. Kaynak biçimi, dipnotlar, ekler, farklı boşluklar ve eksik fıkralar gerçek belgelerle sınanmadan yayın yapmayın. Boyut denetimi tek başına eksiksizliği kanıtlamaz.
- Aşama açık. ANA-005 ve 05. aşama bekliyor.
