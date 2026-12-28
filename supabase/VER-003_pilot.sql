-- VER-003, single verified pilot. Do not run if source already exists.
begin;
do $pilot$ declare l uuid; v uuid; begin
insert into public.legislation(title,legislation_number,legislation_type,category,source_url,official_pdf_url,publication_date,entry_into_force,is_active,source_identifier) values('Fiyat Etiketi Yönetmeliği','19819','Yönetmelik','Tüketicinin Korunması','https://www.mevzuat.gov.tr/MevzuatMetin/yonetmelik/7.5.19819.htm','https://mevzuat.gov.tr/File/GeneratePdf?mevzuatNo=19819&mevzuatTur=KurumVeKurulusYonetmeligi&mevzuatTertip=5','2014-06-28','Yayımı tarihinde',false,'mevzuat:7:5:19819') returning id into l;
insert into public.legislation_versions(legislation_id,version_number,full_html,source_text,verification_details,sha256_hex,imported_from_url,publication_status,verified_at) values(l,1,'<div>

<p><b><span>FİYAT ETİKETİ YÖNETMELİĞİ</span></b></p>

<p><b><span> </span></b></p>

<p><b><span>BİRİNCİ BÖLÜM</span></b></p>

<p><b><span>Amaç, Kapsam, Dayanak ve Tanımlar</span></b></p>

<p><b><span> </span></b></p>

<p><b><span>Amaç</span></b></p>

<p id="madde-1"><b><span>MADDE 1 –</span></b><span>
(1) Bu Yönetmeliğin amacı; perakende olarak satışa sunulan mal ve hizmetlerin etiket,
tarife ve fiyat listelerinin şekli, içeriği, kullanılması ile indirimli satışlara
ilişkin usul ve esasları düzenlemektir.</span></p>

<p><b><span>Kapsam</span></b></p>

<p id="madde-2"><b><span>MADDE 2 –</span></b><span>
(1) Bu Yönetmelik, tüketicilere sunulan mal ve hizmetlere ilişkin etiket,
tarife ve fiyat listelerini kapsar.</span></p>

<p><b><span>Dayanak</span></b></p>

<p id="madde-3"><b><span>MADDE 3 –</span></b><span>
(1) Bu Yönetmelik, 7/11/2013 tarihli ve 6502 sayılı Tüketicinin Korunması
Hakkında Kanunun 54 üncü ve 84 üncü maddelerine dayanılarak hazırlanmıştır.</span></p>

<p><b><span>Tanımlar</span></b></p>

<p id="madde-4"><b><span>MADDE 4 – </span></b><span>(1)
Bu Yönetmelikte geçen;</span></p>

<p><span>a) Açık halde satılan mal: Önceden paketlenmeksizin,
tüketicinin hazır bulunduğu bir ortamda ölçülerek satılan malı,</span></p>

<p><span>b) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Bakanlık:
Ticaret Bakanlığını,</span></p>

<p><span>c) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Fiyat
etiketi: Satıcı tarafından perakende satışa arz edilen mallara ilişkin olarak
Yönetmelik ile belirlenen zorunlu hususlar hakkında tüketicileri bilgilendirme
amacı ile kullanılan etiketi,</span></p>

<p><span>ç) Hizmet: Bir ücret veya menfaat karşılığında yapılan
ya da yapılması taahhüt edilen mal sağlama dışındaki her türlü tüketici
işleminin konusunu,</span></p>

<p><span>d) İndirimli satış: Mevsim değişmeleri, mal
stoklarının eritilmesi, işletmenin açılması, kapanması, devredilmesi,
tasfiyesi, işyeri adresi veya faaliyet konusu değişikliği ve benzeri nedenlerle
indirim yapıldığını gösteren bir ibare ile gerçekleştirilen satışı,</span></p>

<p><span>e) Kanun: Tüketicinin Korunması Hakkında Kanunu,</span></p>

<p><span>f) Mal: Alışverişe konu olan; taşınır eşya, konut veya
tatil amaçlı taşınmaz mallar ile elektronik ortamda kullanılmak üzere
hazırlanan yazılım, ses, görüntü ve benzeri her türlü gayri maddi malları,</span></p>

<p><span>g) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Malın
birim fiyatı: Bir malın ticari teamül ile yerleşmiş satış usul ve şekillerine
göre adet, uzunluk, ağırlık, alan veya hacim ölçülerinden malın türüne uygun
olan ölçü biriminin net miktarıyla ifade edilen tüm vergiler dâhil fiyatını,</span></p>

<p><span>ğ) Malın üretim yeri: Malın üretildiği ülkeyi,</span></p>

<p><span>h) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Satış
fiyatı: Satılan bir malın net miktarı üzerinden hesaplanan tüm vergiler dahil
peşin fiyatını veya sunulan hizmetin tüm vergiler dahil peşin fiyatını,</span></p>

<p><span>ı) Sağlayıcı: Kamu tüzel kişileri de dâhil olmak üzere
ticari veya mesleki amaçlarla tüketiciye hizmet sunan ya da hizmet sunanın
adına ya da hesabına hareket eden gerçek veya tüzel kişiyi,</span></p>

<p><span>i) Satıcı: Kamu tüzel kişileri de dâhil olmak üzere
ticari veya mesleki amaçlarla tüketiciye mal sunan ya da mal sunanın adına ya
da hesabına hareket eden gerçek veya tüzel kişiyi,</span></p>

<p><span>j) Tarife ve fiyat listesi: Mal veya hizmetin satış
fiyatı hakkında tüketicileri bilgilendirmek üzere kullanılan listeyi,</span></p>

<p><span>k) Tüketici: Ticari veya mesleki olmayan amaçlarla
hareket eden gerçek veya tüzel kişiyi,</span></p>

<p><span>l) <b>(Ek:RG-27/7/2019-30844) </b>Yerli
üretim: 17/4/1957 tarihli ve 6948 sayılı Sanayi Sicili Kanununun 1 inci
maddesinin birinci fıkrasında belirtilen işletmeler tarafından Türkiye’de
üretilen mallar, Türkiye’de üretilen el ve ev sanatları ürünleri ile 27/10/1999
tarihli ve 4458 sayılı Gümrük Kanununun 18 inci maddesinde sayılan ürünlerden
Türkiye’de elde edilen veya üretilen malları,</span></p>

<p><span>m) <b>(Ek:RG-27/7/2019-30844) </b>Yerli üretim logosu:
Üretim yeri Türkiye olan mallar için Bakanlıkça tespit ve ilan edilen
şekil, logo veya işareti,</span></p>

<p><span>n) <b>(Ek:RG-18/2/2022-31754)<sup>(2) </sup></b>Net
miktar: Ambalajlı malın, ambalaj malzemesi ve mal ile birlikte ambalajlanan
diğer malzemeler hariç miktarını,</span></p>

<p><span>o) <b>(Ek:RG-11/10/2025-33044)</b> Dara: Açık halde
satılan malın birlikte tartıldığı plastik poşet, streç film ve kese kağıdı gibi
malın birim fiyatını etkilemeyecek nitelikteki ambalajlar hariç olmak üzere
malın birlikte tartıldığı kabın ağırlığını,</span></p>

<p><span>ö) <b>(Ek:RG-11/10/2025-33044) </b>Karekod: Fiyat
listesine erişimi sağlayan görseli,</span></p>

<p><span>ifade eder.</span></p>

<p><b><span>İKİNCİ BÖLÜM</span></b></p>

<p><b><span>Genel Esaslar</span></b></p>

<p><b><span>Etiket bulundurma zorunluluğu</span></b></p>

<p id="madde-5"><b><span>MADDE 5 –</span></b><span>
(1) <b>(Değişik:RG-27/7/2019-30844)</b> Satıcı tarafından perakende satışa arz edilen
malların veya ambalajlarının yahut kaplarının üzerine kolaylıkla görülebilir ve
okunabilir şekilde yazılı, dijital veya elektronik etiket konulması; etiket
konulması mümkün olmayan hâllerde aynı bilgileri kapsayan listelerin
görülebilir ve okunabilir şekilde uygun yerlere asılması zorunludur.</span></p>

<p><span>(2) Etiket ve listelerde aşağıda yer alan hususların
bulunması <b>(Ek ibare:RG-18/2/2022-31754)<sup>(2) </sup></b><u>ve Türkçe
yazılması</u><b> </b>zorunludur:</span></p>

<p><span>a) Malın üretim yeri,</span></p>

<p><span>b) Malın ayırıcı özelliği,</span></p>

<p><span>c) Malın tüm vergiler dâhil satış fiyatı,</span></p>

<p><span>ç) Malın birim fiyatı.</span></p>

<p><span>d) <b>(Ek:RG-18/9/2018-30539)<sup>(1)</sup></b><sup> </sup>Malın
satış fiyatı ve birim fiyatının uygulanmaya başlandığı tarih,</span></p>

<p><span>e) <b>(Ek:RG-18/9/2018-30539)<sup>(1) </sup></b>Üretim
yeri Türkiye olan mallar için Bakanlıkça tespit ve ilan edilen şekil, logo veya
işaret.</span></p>

<p><span>f) <b>(Ek:RG-18/2/2022-31754)<sup>(2)</sup> </b>Ambalajlı
malın satış fiyatından ayrı olarak ambalajın teslimine ve iadesine ilişkin
depozito bedeli var ise söz konusu bedelin tutarı.</span></p>

<p><span>(3) İthal edilmiş mallara ait etiketlerde; malın
üretildiği ülke isminin Türkçe yazılması zorunludur.</span></p>

<p><span>(4) Cam, naylon, karton, kâğıt ve bunlara benzer
maddelerden oluşan kutu, kova, şişe, kavanoz, poşet, torba ve benzeri
ambalajlar içinde tüketiciye satılan malların etiketlerinde; satış fiyatları
ile birim fiyatlarının <b>(Mülga ibare:RG-27/7/2019-30844)</b> (…)<b> </b>kolaylıkla
görülebilir ve okunabilir şekilde yazılması zorunludur.</span></p>

<p><span>(5) Açık halde satılan mallara ilişkin etiketlerde
satış fiyatı yerine sadece birim fiyatının yer alması yeterlidir.</span></p>

<p><span>(6) Malın birim fiyatının satış fiyatıyla aynı olması
halinde birim fiyatının belirtilmesine gerek yoktur.</span></p>

<p><span>(7) <b>(Ek:RG-27/7/2019-30844)</b> Hizmetlerin tarife
ve fiyatlarını gösteren listeler de bu madde hükmüne göre düzenlenerek asılır.
Hizmetlere ilişkin tarifelerde hizmetin ayırıcı özelliği, tüm vergiler dâhil
satış fiyatı ve bu fiyatın uygulanmaya başlandığı tarihin belirtilmesi
yeterlidir.</span></p>

<p><span>(8) <b>(Ek:RG-27/7/2019-30844)</b> Yerli üretim logosu
bulunan etiketlerde ve fiyat listelerinde ayrıca üretim yerinin belirtilmesine
gerek yoktur.</span></p>

<p><b><span>Etiket zorunluluğu olmayan mallar <sup>(3)</sup></span></b></p>

<p id="madde-6"><b><span>MADDE 6 –</span></b><span>
(1) Üzerinde veya ambalajında, etikette aranılan hususlar basılı olarak açıkça
yazılı bulunan mallarla, kitap, dergi ve gazete gibi üzerinde fiyatı
belirtilmiş olan mallarda ve arttırma suretiyle veya özel kanunlarına göre
satışı yapılan mallarda etiket bulundurulması zorunlu değildir.</span></p>

<p><span>(2) <b>(Ek:RG-11/10/2025-33044)</b> Kitap, dergi ve
gazete gibi malların satış fiyatı bilgisi için elektronik cihazlar da
kullanılabilir. Söz konusu cihazların çalışır halde, kolaylıkla ulaşılabilir
bir noktada olması ve yeterli sayıda bulundurulması zorunludur.</span></p>

<p><span>(3) Satış fiyatı, ulusal veya uluslararası borsa veya
benzeri kurum ya da kuruluşlarca ya da ticari örf ve adetlere göre belirlenen
ve uygulanan kıymetli taş veya madenlerden yapılmış mallarda da etiket ve liste
koyma zorunluluğu bulunmamakla birlikte bu malların cinslerine göre birim satış
fiyatları; bu Yönetmelik hükümlerine aykırı olmamak üzere, satışa arz edildikleri
işyerinin uygun bir yerinde kolaylıkla görülebilir ve okunabilir bir şekilde
gösterilir. Bu satış fiyatlarına işçilik bedelinin dahil olup olmadığı ayrıca
belirtilir.</span></p>

<p><b><span>Etiketin konuluş biçimi ve yeri</span></b></p>

<p id="madde-7"><b><span>MADDE 7 – </span></b><span>(1)
Perakende olarak satışa arz edilen mallara konulması zorunlu olan etiketler;
malın niteliğine, malın satışa sunulduğu yerin büyüklüğüne, ticari usul ve
adetlere göre malın veya <b>(Ek ibare:RG-18/2/2022-31754)<sup>(2) </sup></b><u>ambalajının
yahut kaplarının üzerine;</u> aynı nitelikteki mal gruplarının veya raflarının
üzerine konulmak, dikilmek, zımbalanmak, yapıştırılmak, bunlara herhangi bir
bağ ile tutturulmak veya asılmak suretiyle kullanılır.</span></p>

<p><b><span>Tarife ve fiyat listesi</span></b></p>

<p id="madde-8"><b><span>MADDE 8 –</span></b><span> <b>(Değişik:RG-11/10/2025-33044)</b>
</span></p>

<p><span>(1) Hizmetlerin özelliğine ve tüketiciye sunuluş
biçimine göre, tarife ve fiyat listelerine ilişkin belge, levha, pano ve
benzerleri hizmetin sunulduğu işyerinde, ayrıca lokanta, restoran, kafe,
pastane ve benzeri yiyecek ve içecek hizmeti sunulan işyerlerinde ise işyerinin
giriş kapısının önüne, giriş kapısının birden fazla olması durumunda her bir
kapı için ayrı ayrı olacak şekilde ve hizmet sunulan masaların
üstüne, tüketiciler tarafından kolaylıkla görülebilir ve okunabilir şekilde
asılır, takılır veya konulur.</span></p>

<p><span>(2) Lokanta, restoran, kafe, pastane ve benzeri
yiyecek ve içecek hizmeti sunulan işyerlerindeki masalarda fiyat listeleri
tüketicilere karekod ile de gösterilebilir. Ancak tüketicinin talep
etmesi halinde fiyat listesinin ayrıca verilmesi zorunludur.</span></p>

<p><span>(3) Hizmete sunulan tüm ürünlerin, tarife ve fiyat
listelerinde yer alması zorunludur.</span></p>

<p><span>(4) Birinci, ikinci ve üçüncü fıkrada belirtilen
hususlara aykırı hareket edilmesi durumunda, aykırılık sayısının
belirlenmesinde fiyat listelerinde eksik veya hatalı belirtilen ürün sayısı
dikkate alınır.</span></p>

<p><span>(5) Kamuoyunun aydınlatılması ve tüketicinin fiyatlara
erişebilmesine imkân sağlanması amacıyla; lokanta, restoran, kafe, pastane
ve benzeri yiyecek ve içecek hizmeti sunulan işyerleri, fiyat listelerine
ilişkin verileri kurulacak olan sisteme aktarmakla yükümlüdür. Bu veriler
ilgili kurum, kuruluş ve kamuoyuyla paylaşılabilir. Sisteme veri aktarmakla
yükümlü olan işyerlerine yönelik kriterler ile veri aktarımına
ilişkin usul ve esaslar Bakanlıkça belirlenir. Kriterleri belirlenen işyerleri,
veri aktarımına ilişkin usul ve esasların Bakanlığın resmî internet sitesinde
ilan edilmesine müteakip fiyat listelerini üç ay içerisinde sisteme aktarmak
zorundadır.</span></p>

<p><span>(6) <b><span>(Değişik:RG-30/1/2026-33153)</span></b>
Tarife ve fiyat listesinde gösterilen fiyatların dışında herhangi bir isim
altında başka bir ücret alınması hâlinde, bunun tarife ve fiyat listesinde
gösterilmesi zorunludur. Ancak lokanta, kafe, restoran, pastane ve benzeri
yiyecek ve içecek hizmeti sunulan işyerlerinde, 22/5/2003 tarihli ve 4857
sayılı İş Kanununun 51 inci maddesi hükmü saklı kalmak kaydıyla; tüketiciden
servis ücreti, masa ücreti, kuver ücreti ve benzeri herhangi bir isim altında
ilave ödeme talep edilemez.</span></p>

<p><b><span>Etiket, tarife ve fiyat listelerinin biçim ve kapsamı <sup>(4)</sup></span></b></p>

<p id="madde-9"><b><span>MADDE 9 –</span></b><span>
(1) Etiketlerin <b>(Ek ibare:RG-18/9/2018-30539)<sup>(1)</sup></b><u>, tarife
ve fiyat listelerinin</u> üzerindeki rakam ve harflerin; okunabilir, düzgün,
eksiksiz, gerçeğe uygun, yeterli büyüklükte ve başka rakam, kelime ve
işaretlerle karışıklığa sebebiyet vermeyecek şekilde olması, yanıltıcı ve
aldatıcı bilgiler içermemesi zorunludur. Etiketlerin <b>(Ek
ibare:RG-18/9/2018-30539)<sup>(1)</sup></b> <u>, tarife ve fiyat listelerinin</u>
tüketiciler tarafından kolaylıkla görülebilecek, okunabilecek ve hangi mala ait
olduğu açıkça belli olacak şekilde konulması gerekir.</span></p>

<p><span>(2) <b>(Ek:RG-11/10/2025-33044)</b> Açık halde satılan
ürünlerin net miktarı belirlenirken daranın düşürülmesi zorunludur.</span></p>

<p><span>(3) Tarife ve fiyatları, meslek kuruluşları veya
mevzuatına göre bu konuda yetkili bulunan kurum ya da kuruluşlarca belirlenen
hizmetlere ilişkin tarife ve fiyat listelerini içeren belge, levha, pano ve
benzerleri, bu Yönetmelik hükümlerine aykırı olmamak kaydıyla ilgili kurum ve
kuruluşlarca belirli tip ve ebatta hazırlanabilir.</span></p>

<p><span>(4) Yurt dışında ifa edilmesi öngörülen paket tur ve
eğitim hizmetleri ile yurt dışına yönelik ulaşım ve konaklama hizmetlerinin
fiyat listeleri hariç olmak üzere, etiket ve listelerde satış fiyatlarının;
‘Türk Lirası’, ‘TL’ veya ‘</span><span data-original-href="http://www.tcmb.gov.tr/yeni/iletisimgm/TLSimge/TLSimge.jp"><i><span><img src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAkAAAAMCAIAAAA/PgD0AAAABGdBTUEAALGPC/xhBQAAAPpJREFUKFNFkM2qRVAUx7enkJmBOimMpZTI5wOYMFH3KJ1bBjIkM3kszAwMjGWKPAKuu9x9OnfVXuu/92/v9bHRvu/XdX2/Xl/PJwjY/vzZcR7oOA44UlVVFEUQ2LZtA4/gCgTHcVzXBaFpGsMwfd/fDNY0TZIkIYRIkozjuK7rcRxvliSJ7/scx9E0naYpz/N5ni/LcrO2bWVZJgiCZdlhGOZ5/lRFhmFAkiAIdF3/nEZR9Hg87npgpmkqigLiPE/wnudVVfWewbIszMDWdYW+uq77Z4DxZADKsrx7wbPbtk1RFPQMoCgK/FkIhyzLBEEIw7BpGpwZ3vwCJEDYBe8v1B8AAAAASUVORK5CYII=" alt="Türk lirası simgesi"></span></i></span><span>’ simgesi şeklinde yazılması zorunludur.</span></p>

<p><span>(5) Bakanlık, gerektiğinde etiket, tarife ve fiyat
listelerinin, şekil, boyut, cinsleri ile benzeri hususları tespit ve ilan eder.</span></p>

<p><b><span>Malın veya hizmetin satış fiyatı</span></b></p>

<p id="madde-10"><b><span>MADDE 10 –</span></b><span>
(1) Malın satış fiyatı ile kasa fiyatı arasında fark olması durumunda tüketici
lehine olan fiyat uygulanır.</span></p>

<p><span>(2) Bir malın veya hizmetin miktar, sayı, ebat ve benzeri
farklı birimlerden satışı yapıldığı takdirde, her birime uygulanan fiyatlar,
etiketlerde, tarife ve fiyat listelerinde ayrı ayrı gösterilir.</span></p>

<p><b><span>ÜÇÜNCÜ BÖLÜM</span></b></p>

<p><b><span>Çeşitli ve Son Hükümler</span></b></p>

<p><b><span>İndirimli satışlar</span></b></p>

<p id="madde-11"><b><span>MADDE 11 –</span></b><span>
(1) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>İndirimli satışa konu
edilen mal veya hizmetin indirimli satış fiyatı, indirimden önceki fiyatı,
tarife ve fiyat listeleri ile etiketlerinde gösterilir. <b>(Değişik ikinci ve
üçüncü cümle:RG-11/10/2025-33044)</b> İndirimli satışa konu edilen mal veya
hizmetin indirimden önceki satış fiyatının tespitinde, mal satışlarında
indirimin uygulandığı tarihten önceki on gün içinde uygulanan en düşük fiyatı
esas alınır. Meyve ve sebze gibi çabuk bozulabilen mallar ile hizmetlere
ilişkin etiket, tarife ve fiyat listelerinde indirim miktarı veya oranı
hesaplanırken indirimli fiyattan bir önceki fiyat esas alınır. Bu hususlara
ilişkin ispat külfeti satıcı veya sağlayıcıya aittir.</span></p>

<p><span>(2) Fiyat indirimine giren mal veya hizmetin etiket,
tarife ve fiyat listelerinde, bu Yönetmeliğe göre yer alması gereken hususlara
ek olarak, indirimli satış fiyatının, bu Yönetmelik hükümlerine aykırı olmamak
üzere malın veya hizmetin indirim öncesi satış fiyatıyla birlikte <b>(Değişik
ibare:RG-27/7/2019-30844)</b> <u>, görülebilir ve okunabilir şekilde</u>
gösterilmesi zorunludur.</span></p>

<p><span>(3) Bir işletmenin, açılması, devredilmesi, işyeri
adresi veya faaliyet konusu değişikliği nedeniyle yapacağı indirimli satışların
süresi üç ayı, 13/1/2011 tarihli ve 6102 sayılı Türk Ticaret Kanunu hükümlerine
göre tasfiye durumunda ise altı ayı geçemez.</span></p>

<p><b><span>Toptan ve perakende satışların birlikte yapıldığı
durumlar</span></b></p>

<p id="madde-12"><b><span>MADDE 12 –</span></b><span>
(1) Toptan ve perakende satışların birlikte yapıldığı yerlerde, perakende
satışlar hakkında bu Yönetmelik hükümleri uygulanır.</span></p>

<p><b><span>Denetim</span></b></p>

<p id="madde-13"><b><span>MADDE 13 –</span></b><span>
(1) Bakanlık, belediyeler ve ilgili odalar bu Yönetmelik hükümlerinin
uygulanması ve izlenmesine ilişkin işleri yürütmekle görevlidir. Bu Yönetmeliğe
aykırı uygulamaların tespit edilmesi halinde, tespit edilen aykırılık, gereği
yapılmak üzere aykırı uygulamayı yapanın merkezinin bulunduğu valiliğe
gönderilir.</span></p>

<p><b><span>Yürürlükten kaldırılan yönetmelik</span></b></p>

<p id="madde-14"><b><span>MADDE 14 –</span></b><span>
(1) 13/6/2003 tarihli ve 25137 sayılı Resmî Gazete’de yayımlanan Etiket, Tarife
ve Fiyat Listeleri Yönetmeliği yürürlükten kaldırılmıştır.</span></p>

<p><b><span>Yürürlük</span></b></p>

<p id="madde-15"><b><span>MADDE 15 –</span></b><span>
(1) Bu Yönetmelik yayımı tarihinde yürürlüğe girer.</span></p>

<p><b><span>Yürütme</span></b></p>

<p id="madde-16"><b><span>MADDE 16 –</span></b><span> <b>(Değişik:RG-11/10/2025-33044)
</b></span></p>

<p><span>(1) Bu Yönetmelik hükümlerini Ticaret Bakanı yürütür.</span></p>

<p id="dipnotlar"><span>________________</span></p>

<p><i>(1)</i><i><span>
</span>Bu değişiklik yayımı tarihinden on beş gün sonra yürürlüğe girer.</i></p>

<p><i>(2) Bu değişiklik 1/3/2022 tarihinde yürürlüğe girer.</i></p>

<p><i>(3) 11/10/2025 tarihli ve 33044 sayılı Resmî Gazete’de yayımlanan
değişiklik ile bu maddeye birinci fıkradan sonra gelmek üzere fıkra eklenmiş ve
diğer fıkra buna göre teselsül ettirilmiştir.</i></p>

<p><i>(4) 11/10/2025 tarihli ve 33044 sayılı Resmî Gazete’de yayımlanan
değişiklik ile bu maddeye birinci fıkradan sonra gelmek üzere fıkra eklenmiş ve
diğer fıkralar buna göre teselsül ettirilmiştir.</i></p>

<p><i> </i></p>

<div id="degisiklik-tablosu">

<table>
 <tbody><tr>
  <td rowspan="5">
  <p><span> </span></p>
  </td>
  <td colspan="2">
  <p><b><span>Yönetmeliğin Yayımlandığı Resmî Gazete’nin</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><b><span>Tarihi</span></b></p>
  </td>
  <td>
  <p><b><span>Sayısı</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>28/6/2014</span></p>
  </td>
  <td>
  <p><span>29044</span></p>
  </td>
 </tr>
 <tr>
  <td colspan="2">
  <p><b><span>Yönetmelikte Değişiklik Yapan Yönetmeliklerin
  Yayımlandığı Resmî Gazetelerin</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><b><span>Tarihi</span></b></p>
  </td>
  <td>
  <p><b><span>Sayısı</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>1.     
   </span></p>
  </td>
  <td>
  <p><span>18/9/2018</span></p>
  </td>
  <td>
  <p><span>30539</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>2.</span></p>
  </td>
  <td>
  <p><span>27/7/2019</span></p>
  </td>
  <td>
  <p><span>30844</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>3.</span></p>
  </td>
  <td>
  <p><span>18/2/2022</span></p>
  </td>
  <td>
  <p><span>31754</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>4.</span></p>
  </td>
  <td>
  <p><span>19/12/2023</span></p>
  </td>
  <td>
  <p><span>32404</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>5.</span></p>
  </td>
  <td>
  <p><span>11/10/2025</span></p>
  </td>
  <td>
  <p><span>33044</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>6.     
   </span></p>
  </td>
  <td>
  <p><span>30/1/2026</span></p>
  </td>
  <td>
  <p><span>33153</span></p>
  </td>
 </tr>
</tbody></table>

</div>

<p><i><span> </span></i></p>

</div>','FİYAT ETİKETİ YÖNETMELİĞİ

 

BİRİNCİ BÖLÜM

Amaç, Kapsam, Dayanak ve Tanımlar

 

Amaç

MADDE 1 – (1) Bu Yönetmeliğin amacı; perakende olarak satışa sunulan mal ve hizmetlerin etiket, tarife ve fiyat listelerinin şekli, içeriği, kullanılması ile indirimli satışlara ilişkin usul ve esasları düzenlemektir.

Kapsam

MADDE 2 – (1) Bu Yönetmelik, tüketicilere sunulan mal ve hizmetlere ilişkin etiket, tarife ve fiyat listelerini kapsar.

Dayanak

MADDE 3 – (1) Bu Yönetmelik, 7/11/2013 tarihli ve 6502 sayılı Tüketicinin Korunması Hakkında Kanunun 54 üncü ve 84 üncü maddelerine dayanılarak hazırlanmıştır.

Tanımlar

MADDE 4 – (1) Bu Yönetmelikte geçen;

a) Açık halde satılan mal: Önceden paketlenmeksizin, tüketicinin hazır bulunduğu bir ortamda ölçülerek satılan malı,

b) (Değişik:RG-18/2/2022-31754)(2) Bakanlık: Ticaret Bakanlığını,

c) (Değişik:RG-18/2/2022-31754)(2) Fiyat etiketi: Satıcı tarafından perakende satışa arz edilen mallara ilişkin olarak Yönetmelik ile belirlenen zorunlu hususlar hakkında tüketicileri bilgilendirme amacı ile kullanılan etiketi,

ç) Hizmet: Bir ücret veya menfaat karşılığında yapılan ya da yapılması taahhüt edilen mal sağlama dışındaki her türlü tüketici işleminin konusunu,

d) İndirimli satış: Mevsim değişmeleri, mal stoklarının eritilmesi, işletmenin açılması, kapanması, devredilmesi, tasfiyesi, işyeri adresi veya faaliyet konusu değişikliği ve benzeri nedenlerle indirim yapıldığını gösteren bir ibare ile gerçekleştirilen satışı,

e) Kanun: Tüketicinin Korunması Hakkında Kanunu,

f) Mal: Alışverişe konu olan; taşınır eşya, konut veya tatil amaçlı taşınmaz mallar ile elektronik ortamda kullanılmak üzere hazırlanan yazılım, ses, görüntü ve benzeri her türlü gayri maddi malları,

g) (Değişik:RG-18/2/2022-31754)(2) Malın birim fiyatı: Bir malın ticari teamül ile yerleşmiş satış usul ve şekillerine göre adet, uzunluk, ağırlık, alan veya hacim ölçülerinden malın türüne uygun olan ölçü biriminin net miktarıyla ifade edilen tüm vergiler dâhil fiyatını,

ğ) Malın üretim yeri: Malın üretildiği ülkeyi,

h) (Değişik:RG-18/2/2022-31754)(2) Satış fiyatı: Satılan bir malın net miktarı üzerinden hesaplanan tüm vergiler dahil peşin fiyatını veya sunulan hizmetin tüm vergiler dahil peşin fiyatını,

ı) Sağlayıcı: Kamu tüzel kişileri de dâhil olmak üzere ticari veya mesleki amaçlarla tüketiciye hizmet sunan ya da hizmet sunanın adına ya da hesabına hareket eden gerçek veya tüzel kişiyi,

i) Satıcı: Kamu tüzel kişileri de dâhil olmak üzere ticari veya mesleki amaçlarla tüketiciye mal sunan ya da mal sunanın adına ya da hesabına hareket eden gerçek veya tüzel kişiyi,

j) Tarife ve fiyat listesi: Mal veya hizmetin satış fiyatı hakkında tüketicileri bilgilendirmek üzere kullanılan listeyi,

k) Tüketici: Ticari veya mesleki olmayan amaçlarla hareket eden gerçek veya tüzel kişiyi,

l) (Ek:RG-27/7/2019-30844) Yerli üretim: 17/4/1957 tarihli ve 6948 sayılı Sanayi Sicili Kanununun 1 inci maddesinin birinci fıkrasında belirtilen işletmeler tarafından Türkiye’de üretilen mallar, Türkiye’de üretilen el ve ev sanatları ürünleri ile 27/10/1999 tarihli ve 4458 sayılı Gümrük Kanununun 18 inci maddesinde sayılan ürünlerden Türkiye’de elde edilen veya üretilen malları,

m) (Ek:RG-27/7/2019-30844) Yerli üretim logosu: Üretim yeri Türkiye olan mallar için Bakanlıkça tespit ve ilan edilen şekil, logo veya işareti,

n) (Ek:RG-18/2/2022-31754)(2) Net miktar: Ambalajlı malın, ambalaj malzemesi ve mal ile birlikte ambalajlanan diğer malzemeler hariç miktarını,

o) (Ek:RG-11/10/2025-33044) Dara: Açık halde satılan malın birlikte tartıldığı plastik poşet, streç film ve kese kağıdı gibi malın birim fiyatını etkilemeyecek nitelikteki ambalajlar hariç olmak üzere malın birlikte tartıldığı kabın ağırlığını,

ö) (Ek:RG-11/10/2025-33044) Karekod: Fiyat listesine erişimi sağlayan görseli,

ifade eder.

İKİNCİ BÖLÜM

Genel Esaslar

Etiket bulundurma zorunluluğu

MADDE 5 – (1) (Değişik:RG-27/7/2019-30844) Satıcı tarafından perakende satışa arz edilen malların veya ambalajlarının yahut kaplarının üzerine kolaylıkla görülebilir ve okunabilir şekilde yazılı, dijital veya elektronik etiket konulması; etiket konulması mümkün olmayan hâllerde aynı bilgileri kapsayan listelerin görülebilir ve okunabilir şekilde uygun yerlere asılması zorunludur.

(2) Etiket ve listelerde aşağıda yer alan hususların bulunması (Ek ibare:RG-18/2/2022-31754)(2) ve Türkçe yazılması zorunludur:

a) Malın üretim yeri,

b) Malın ayırıcı özelliği,

c) Malın tüm vergiler dâhil satış fiyatı,

ç) Malın birim fiyatı.

d) (Ek:RG-18/9/2018-30539)(1) Malın satış fiyatı ve birim fiyatının uygulanmaya başlandığı tarih,

e) (Ek:RG-18/9/2018-30539)(1) Üretim yeri Türkiye olan mallar için Bakanlıkça tespit ve ilan edilen şekil, logo veya işaret.

f) (Ek:RG-18/2/2022-31754)(2) Ambalajlı malın satış fiyatından ayrı olarak ambalajın teslimine ve iadesine ilişkin depozito bedeli var ise söz konusu bedelin tutarı.

(3) İthal edilmiş mallara ait etiketlerde; malın üretildiği ülke isminin Türkçe yazılması zorunludur.

(4) Cam, naylon, karton, kâğıt ve bunlara benzer maddelerden oluşan kutu, kova, şişe, kavanoz, poşet, torba ve benzeri ambalajlar içinde tüketiciye satılan malların etiketlerinde; satış fiyatları ile birim fiyatlarının (Mülga ibare:RG-27/7/2019-30844) (…) kolaylıkla görülebilir ve okunabilir şekilde yazılması zorunludur.

(5) Açık halde satılan mallara ilişkin etiketlerde satış fiyatı yerine sadece birim fiyatının yer alması yeterlidir.

(6) Malın birim fiyatının satış fiyatıyla aynı olması halinde birim fiyatının belirtilmesine gerek yoktur.

(7) (Ek:RG-27/7/2019-30844) Hizmetlerin tarife ve fiyatlarını gösteren listeler de bu madde hükmüne göre düzenlenerek asılır. Hizmetlere ilişkin tarifelerde hizmetin ayırıcı özelliği, tüm vergiler dâhil satış fiyatı ve bu fiyatın uygulanmaya başlandığı tarihin belirtilmesi yeterlidir.

(8) (Ek:RG-27/7/2019-30844) Yerli üretim logosu bulunan etiketlerde ve fiyat listelerinde ayrıca üretim yerinin belirtilmesine gerek yoktur.

Etiket zorunluluğu olmayan mallar (3)

MADDE 6 – (1) Üzerinde veya ambalajında, etikette aranılan hususlar basılı olarak açıkça yazılı bulunan mallarla, kitap, dergi ve gazete gibi üzerinde fiyatı belirtilmiş olan mallarda ve arttırma suretiyle veya özel kanunlarına göre satışı yapılan mallarda etiket bulundurulması zorunlu değildir.

(2) (Ek:RG-11/10/2025-33044) Kitap, dergi ve gazete gibi malların satış fiyatı bilgisi için elektronik cihazlar da kullanılabilir. Söz konusu cihazların çalışır halde, kolaylıkla ulaşılabilir bir noktada olması ve yeterli sayıda bulundurulması zorunludur.

(3) Satış fiyatı, ulusal veya uluslararası borsa veya benzeri kurum ya da kuruluşlarca ya da ticari örf ve adetlere göre belirlenen ve uygulanan kıymetli taş veya madenlerden yapılmış mallarda da etiket ve liste koyma zorunluluğu bulunmamakla birlikte bu malların cinslerine göre birim satış fiyatları; bu Yönetmelik hükümlerine aykırı olmamak üzere, satışa arz edildikleri işyerinin uygun bir yerinde kolaylıkla görülebilir ve okunabilir bir şekilde gösterilir. Bu satış fiyatlarına işçilik bedelinin dahil olup olmadığı ayrıca belirtilir.

Etiketin konuluş biçimi ve yeri

MADDE 7 – (1) Perakende olarak satışa arz edilen mallara konulması zorunlu olan etiketler; malın niteliğine, malın satışa sunulduğu yerin büyüklüğüne, ticari usul ve adetlere göre malın veya (Ek ibare:RG-18/2/2022-31754)(2) ambalajının yahut kaplarının üzerine; aynı nitelikteki mal gruplarının veya raflarının üzerine konulmak, dikilmek, zımbalanmak, yapıştırılmak, bunlara herhangi bir bağ ile tutturulmak veya asılmak suretiyle kullanılır.

Tarife ve fiyat listesi

MADDE 8 – (Değişik:RG-11/10/2025-33044)

(1) Hizmetlerin özelliğine ve tüketiciye sunuluş biçimine göre, tarife ve fiyat listelerine ilişkin belge, levha, pano ve benzerleri hizmetin sunulduğu işyerinde, ayrıca lokanta, restoran, kafe, pastane ve benzeri yiyecek ve içecek hizmeti sunulan işyerlerinde ise işyerinin giriş kapısının önüne, giriş kapısının birden fazla olması durumunda her bir kapı için ayrı ayrı olacak şekilde ve hizmet sunulan masaların üstüne, tüketiciler tarafından kolaylıkla görülebilir ve okunabilir şekilde asılır, takılır veya konulur.

(2) Lokanta, restoran, kafe, pastane ve benzeri yiyecek ve içecek hizmeti sunulan işyerlerindeki masalarda fiyat listeleri tüketicilere karekod ile de gösterilebilir. Ancak tüketicinin talep etmesi halinde fiyat listesinin ayrıca verilmesi zorunludur.

(3) Hizmete sunulan tüm ürünlerin, tarife ve fiyat listelerinde yer alması zorunludur.

(4) Birinci, ikinci ve üçüncü fıkrada belirtilen hususlara aykırı hareket edilmesi durumunda, aykırılık sayısının belirlenmesinde fiyat listelerinde eksik veya hatalı belirtilen ürün sayısı dikkate alınır.

(5) Kamuoyunun aydınlatılması ve tüketicinin fiyatlara erişebilmesine imkân sağlanması amacıyla; lokanta, restoran, kafe, pastane ve benzeri yiyecek ve içecek hizmeti sunulan işyerleri, fiyat listelerine ilişkin verileri kurulacak olan sisteme aktarmakla yükümlüdür. Bu veriler ilgili kurum, kuruluş ve kamuoyuyla paylaşılabilir. Sisteme veri aktarmakla yükümlü olan işyerlerine yönelik kriterler ile veri aktarımına ilişkin usul ve esaslar Bakanlıkça belirlenir. Kriterleri belirlenen işyerleri, veri aktarımına ilişkin usul ve esasların Bakanlığın resmî internet sitesinde ilan edilmesine müteakip fiyat listelerini üç ay içerisinde sisteme aktarmak zorundadır.

(6) (Değişik:RG-30/1/2026-33153) Tarife ve fiyat listesinde gösterilen fiyatların dışında herhangi bir isim altında başka bir ücret alınması hâlinde, bunun tarife ve fiyat listesinde gösterilmesi zorunludur. Ancak lokanta, kafe, restoran, pastane ve benzeri yiyecek ve içecek hizmeti sunulan işyerlerinde, 22/5/2003 tarihli ve 4857 sayılı İş Kanununun 51 inci maddesi hükmü saklı kalmak kaydıyla; tüketiciden servis ücreti, masa ücreti, kuver ücreti ve benzeri herhangi bir isim altında ilave ödeme talep edilemez.

Etiket, tarife ve fiyat listelerinin biçim ve kapsamı (4)

MADDE 9 – (1) Etiketlerin (Ek ibare:RG-18/9/2018-30539)(1), tarife ve fiyat listelerinin üzerindeki rakam ve harflerin; okunabilir, düzgün, eksiksiz, gerçeğe uygun, yeterli büyüklükte ve başka rakam, kelime ve işaretlerle karışıklığa sebebiyet vermeyecek şekilde olması, yanıltıcı ve aldatıcı bilgiler içermemesi zorunludur. Etiketlerin (Ek ibare:RG-18/9/2018-30539)(1) , tarife ve fiyat listelerinin tüketiciler tarafından kolaylıkla görülebilecek, okunabilecek ve hangi mala ait olduğu açıkça belli olacak şekilde konulması gerekir.

(2) (Ek:RG-11/10/2025-33044) Açık halde satılan ürünlerin net miktarı belirlenirken daranın düşürülmesi zorunludur.

(3) Tarife ve fiyatları, meslek kuruluşları veya mevzuatına göre bu konuda yetkili bulunan kurum ya da kuruluşlarca belirlenen hizmetlere ilişkin tarife ve fiyat listelerini içeren belge, levha, pano ve benzerleri, bu Yönetmelik hükümlerine aykırı olmamak kaydıyla ilgili kurum ve kuruluşlarca belirli tip ve ebatta hazırlanabilir.

(4) Yurt dışında ifa edilmesi öngörülen paket tur ve eğitim hizmetleri ile yurt dışına yönelik ulaşım ve konaklama hizmetlerinin fiyat listeleri hariç olmak üzere, etiket ve listelerde satış fiyatlarının; ‘Türk Lirası’, ‘TL’ veya ‘’ simgesi şeklinde yazılması zorunludur.

(5) Bakanlık, gerektiğinde etiket, tarife ve fiyat listelerinin, şekil, boyut, cinsleri ile benzeri hususları tespit ve ilan eder.

Malın veya hizmetin satış fiyatı

MADDE 10 – (1) Malın satış fiyatı ile kasa fiyatı arasında fark olması durumunda tüketici lehine olan fiyat uygulanır.

(2) Bir malın veya hizmetin miktar, sayı, ebat ve benzeri farklı birimlerden satışı yapıldığı takdirde, her birime uygulanan fiyatlar, etiketlerde, tarife ve fiyat listelerinde ayrı ayrı gösterilir.

ÜÇÜNCÜ BÖLÜM

Çeşitli ve Son Hükümler

İndirimli satışlar

MADDE 11 – (1) (Değişik:RG-18/2/2022-31754)(2) İndirimli satışa konu edilen mal veya hizmetin indirimli satış fiyatı, indirimden önceki fiyatı, tarife ve fiyat listeleri ile etiketlerinde gösterilir. (Değişik ikinci ve üçüncü cümle:RG-11/10/2025-33044) İndirimli satışa konu edilen mal veya hizmetin indirimden önceki satış fiyatının tespitinde, mal satışlarında indirimin uygulandığı tarihten önceki on gün içinde uygulanan en düşük fiyatı esas alınır. Meyve ve sebze gibi çabuk bozulabilen mallar ile hizmetlere ilişkin etiket, tarife ve fiyat listelerinde indirim miktarı veya oranı hesaplanırken indirimli fiyattan bir önceki fiyat esas alınır. Bu hususlara ilişkin ispat külfeti satıcı veya sağlayıcıya aittir.

(2) Fiyat indirimine giren mal veya hizmetin etiket, tarife ve fiyat listelerinde, bu Yönetmeliğe göre yer alması gereken hususlara ek olarak, indirimli satış fiyatının, bu Yönetmelik hükümlerine aykırı olmamak üzere malın veya hizmetin indirim öncesi satış fiyatıyla birlikte (Değişik ibare:RG-27/7/2019-30844) , görülebilir ve okunabilir şekilde gösterilmesi zorunludur.

(3) Bir işletmenin, açılması, devredilmesi, işyeri adresi veya faaliyet konusu değişikliği nedeniyle yapacağı indirimli satışların süresi üç ayı, 13/1/2011 tarihli ve 6102 sayılı Türk Ticaret Kanunu hükümlerine göre tasfiye durumunda ise altı ayı geçemez.

Toptan ve perakende satışların birlikte yapıldığı durumlar

MADDE 12 – (1) Toptan ve perakende satışların birlikte yapıldığı yerlerde, perakende satışlar hakkında bu Yönetmelik hükümleri uygulanır.

Denetim

MADDE 13 – (1) Bakanlık, belediyeler ve ilgili odalar bu Yönetmelik hükümlerinin uygulanması ve izlenmesine ilişkin işleri yürütmekle görevlidir. Bu Yönetmeliğe aykırı uygulamaların tespit edilmesi halinde, tespit edilen aykırılık, gereği yapılmak üzere aykırı uygulamayı yapanın merkezinin bulunduğu valiliğe gönderilir.

Yürürlükten kaldırılan yönetmelik

MADDE 14 – (1) 13/6/2003 tarihli ve 25137 sayılı Resmî Gazete’de yayımlanan Etiket, Tarife ve Fiyat Listeleri Yönetmeliği yürürlükten kaldırılmıştır.

Yürürlük

MADDE 15 – (1) Bu Yönetmelik yayımı tarihinde yürürlüğe girer.

Yürütme

MADDE 16 – (Değişik:RG-11/10/2025-33044)

(1) Bu Yönetmelik hükümlerini Ticaret Bakanı yürütür.

________________

(1) Bu değişiklik yayımı tarihinden on beş gün sonra yürürlüğe girer.

(2) Bu değişiklik 1/3/2022 tarihinde yürürlüğe girer.

(3) 11/10/2025 tarihli ve 33044 sayılı Resmî Gazete’de yayımlanan değişiklik ile bu maddeye birinci fıkradan sonra gelmek üzere fıkra eklenmiş ve diğer fıkra buna göre teselsül ettirilmiştir.

(4) 11/10/2025 tarihli ve 33044 sayılı Resmî Gazete’de yayımlanan değişiklik ile bu maddeye birinci fıkradan sonra gelmek üzere fıkra eklenmiş ve diğer fıkralar buna göre teselsül ettirilmiştir.

 

 

	

Yönetmeliğin Yayımlandığı Resmî Gazete’nin




Tarihi

	

Sayısı




28/6/2014

	

29044




Yönetmelikte Değişiklik Yapan Yönetmeliklerin Yayımlandığı Resmî Gazetelerin




Tarihi

	

Sayısı




1.       

	

18/9/2018

	

30539




2.

	

27/7/2019

	

30844




3.

	

18/2/2022

	

31754




4.

	

19/12/2023

	

32404




5.

	

11/10/2025

	

33044




6.       

	

30/1/2026

	

33153

 ','{"method": "official_html_pdf_text_comparison", "verified_date": "2026-12-28", "normalized_chars": 12846, "text_match": true, "article_count": 16, "footnote_count": 4, "temporary_article_count": 0, "annex_count": 0, "change_table": true, "embedded_official_tl_png": true, "source_text_sha256": "83871b85724ee19343f847d61b508a3150191d14834caaf4dd1220a01809f3f3", "pdf_text_sha256": "7b2631de7c2578685c2a0703118b6ad6de223b5c889d4c12b032f12788af0830", "html_sha256": "c84302cbf0889acb1d3060135053c05e7f86997d7a2876fc80e5e92b6f1d455a"}'::jsonb,'c84302cbf0889acb1d3060135053c05e7f86997d7a2876fc80e5e92b6f1d455a','https://www.mevzuat.gov.tr/MevzuatMetin/yonetmelik/7.5.19819.htm','verified',now()) returning id into v;
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'1','Amaç',1,'article','<p><b><span>Amaç</span></b></p><p id="madde-1"><b><span>MADDE 1 –</span></b><span>
(1) Bu Yönetmeliğin amacı; perakende olarak satışa sunulan mal ve hizmetlerin etiket,
tarife ve fiyat listelerinin şekli, içeriği, kullanılması ile indirimli satışlara
ilişkin usul ve esasları düzenlemektir.</span></p>','madde-1');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'2','Kapsam',2,'article','<p><b><span>Kapsam</span></b></p><p id="madde-2"><b><span>MADDE 2 –</span></b><span>
(1) Bu Yönetmelik, tüketicilere sunulan mal ve hizmetlere ilişkin etiket,
tarife ve fiyat listelerini kapsar.</span></p>','madde-2');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'3','Dayanak',3,'article','<p><b><span>Dayanak</span></b></p><p id="madde-3"><b><span>MADDE 3 –</span></b><span>
(1) Bu Yönetmelik, 7/11/2013 tarihli ve 6502 sayılı Tüketicinin Korunması
Hakkında Kanunun 54 üncü ve 84 üncü maddelerine dayanılarak hazırlanmıştır.</span></p>','madde-3');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'4','Tanımlar',4,'article','<p><b><span>Tanımlar</span></b></p><p id="madde-4"><b><span>MADDE 4 – </span></b><span>(1)
Bu Yönetmelikte geçen;</span></p><p><span>a) Açık halde satılan mal: Önceden paketlenmeksizin,
tüketicinin hazır bulunduğu bir ortamda ölçülerek satılan malı,</span></p><p><span>b) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Bakanlık:
Ticaret Bakanlığını,</span></p><p><span>c) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Fiyat
etiketi: Satıcı tarafından perakende satışa arz edilen mallara ilişkin olarak
Yönetmelik ile belirlenen zorunlu hususlar hakkında tüketicileri bilgilendirme
amacı ile kullanılan etiketi,</span></p><p><span>ç) Hizmet: Bir ücret veya menfaat karşılığında yapılan
ya da yapılması taahhüt edilen mal sağlama dışındaki her türlü tüketici
işleminin konusunu,</span></p><p><span>d) İndirimli satış: Mevsim değişmeleri, mal
stoklarının eritilmesi, işletmenin açılması, kapanması, devredilmesi,
tasfiyesi, işyeri adresi veya faaliyet konusu değişikliği ve benzeri nedenlerle
indirim yapıldığını gösteren bir ibare ile gerçekleştirilen satışı,</span></p><p><span>e) Kanun: Tüketicinin Korunması Hakkında Kanunu,</span></p><p><span>f) Mal: Alışverişe konu olan; taşınır eşya, konut veya
tatil amaçlı taşınmaz mallar ile elektronik ortamda kullanılmak üzere
hazırlanan yazılım, ses, görüntü ve benzeri her türlü gayri maddi malları,</span></p><p><span>g) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Malın
birim fiyatı: Bir malın ticari teamül ile yerleşmiş satış usul ve şekillerine
göre adet, uzunluk, ağırlık, alan veya hacim ölçülerinden malın türüne uygun
olan ölçü biriminin net miktarıyla ifade edilen tüm vergiler dâhil fiyatını,</span></p><p><span>ğ) Malın üretim yeri: Malın üretildiği ülkeyi,</span></p><p><span>h) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>Satış
fiyatı: Satılan bir malın net miktarı üzerinden hesaplanan tüm vergiler dahil
peşin fiyatını veya sunulan hizmetin tüm vergiler dahil peşin fiyatını,</span></p><p><span>ı) Sağlayıcı: Kamu tüzel kişileri de dâhil olmak üzere
ticari veya mesleki amaçlarla tüketiciye hizmet sunan ya da hizmet sunanın
adına ya da hesabına hareket eden gerçek veya tüzel kişiyi,</span></p><p><span>i) Satıcı: Kamu tüzel kişileri de dâhil olmak üzere
ticari veya mesleki amaçlarla tüketiciye mal sunan ya da mal sunanın adına ya
da hesabına hareket eden gerçek veya tüzel kişiyi,</span></p><p><span>j) Tarife ve fiyat listesi: Mal veya hizmetin satış
fiyatı hakkında tüketicileri bilgilendirmek üzere kullanılan listeyi,</span></p><p><span>k) Tüketici: Ticari veya mesleki olmayan amaçlarla
hareket eden gerçek veya tüzel kişiyi,</span></p><p><span>l) <b>(Ek:RG-27/7/2019-30844) </b>Yerli
üretim: 17/4/1957 tarihli ve 6948 sayılı Sanayi Sicili Kanununun 1 inci
maddesinin birinci fıkrasında belirtilen işletmeler tarafından Türkiye’de
üretilen mallar, Türkiye’de üretilen el ve ev sanatları ürünleri ile 27/10/1999
tarihli ve 4458 sayılı Gümrük Kanununun 18 inci maddesinde sayılan ürünlerden
Türkiye’de elde edilen veya üretilen malları,</span></p><p><span>m) <b>(Ek:RG-27/7/2019-30844) </b>Yerli üretim logosu:
Üretim yeri Türkiye olan mallar için Bakanlıkça tespit ve ilan edilen
şekil, logo veya işareti,</span></p><p><span>n) <b>(Ek:RG-18/2/2022-31754)<sup>(2) </sup></b>Net
miktar: Ambalajlı malın, ambalaj malzemesi ve mal ile birlikte ambalajlanan
diğer malzemeler hariç miktarını,</span></p><p><span>o) <b>(Ek:RG-11/10/2025-33044)</b> Dara: Açık halde
satılan malın birlikte tartıldığı plastik poşet, streç film ve kese kağıdı gibi
malın birim fiyatını etkilemeyecek nitelikteki ambalajlar hariç olmak üzere
malın birlikte tartıldığı kabın ağırlığını,</span></p><p><span>ö) <b>(Ek:RG-11/10/2025-33044) </b>Karekod: Fiyat
listesine erişimi sağlayan görseli,</span></p><p><span>ifade eder.</span></p>','madde-4');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'5','Etiket bulundurma zorunluluğu',5,'article','<p><b><span>Etiket bulundurma zorunluluğu</span></b></p><p id="madde-5"><b><span>MADDE 5 –</span></b><span>
(1) <b>(Değişik:RG-27/7/2019-30844)</b> Satıcı tarafından perakende satışa arz edilen
malların veya ambalajlarının yahut kaplarının üzerine kolaylıkla görülebilir ve
okunabilir şekilde yazılı, dijital veya elektronik etiket konulması; etiket
konulması mümkün olmayan hâllerde aynı bilgileri kapsayan listelerin
görülebilir ve okunabilir şekilde uygun yerlere asılması zorunludur.</span></p><p><span>(2) Etiket ve listelerde aşağıda yer alan hususların
bulunması <b>(Ek ibare:RG-18/2/2022-31754)<sup>(2) </sup></b><u>ve Türkçe
yazılması</u><b> </b>zorunludur:</span></p><p><span>a) Malın üretim yeri,</span></p><p><span>b) Malın ayırıcı özelliği,</span></p><p><span>c) Malın tüm vergiler dâhil satış fiyatı,</span></p><p><span>ç) Malın birim fiyatı.</span></p><p><span>d) <b>(Ek:RG-18/9/2018-30539)<sup>(1)</sup></b><sup> </sup>Malın
satış fiyatı ve birim fiyatının uygulanmaya başlandığı tarih,</span></p><p><span>e) <b>(Ek:RG-18/9/2018-30539)<sup>(1) </sup></b>Üretim
yeri Türkiye olan mallar için Bakanlıkça tespit ve ilan edilen şekil, logo veya
işaret.</span></p><p><span>f) <b>(Ek:RG-18/2/2022-31754)<sup>(2)</sup> </b>Ambalajlı
malın satış fiyatından ayrı olarak ambalajın teslimine ve iadesine ilişkin
depozito bedeli var ise söz konusu bedelin tutarı.</span></p><p><span>(3) İthal edilmiş mallara ait etiketlerde; malın
üretildiği ülke isminin Türkçe yazılması zorunludur.</span></p><p><span>(4) Cam, naylon, karton, kâğıt ve bunlara benzer
maddelerden oluşan kutu, kova, şişe, kavanoz, poşet, torba ve benzeri
ambalajlar içinde tüketiciye satılan malların etiketlerinde; satış fiyatları
ile birim fiyatlarının <b>(Mülga ibare:RG-27/7/2019-30844)</b> (…)<b> </b>kolaylıkla
görülebilir ve okunabilir şekilde yazılması zorunludur.</span></p><p><span>(5) Açık halde satılan mallara ilişkin etiketlerde
satış fiyatı yerine sadece birim fiyatının yer alması yeterlidir.</span></p><p><span>(6) Malın birim fiyatının satış fiyatıyla aynı olması
halinde birim fiyatının belirtilmesine gerek yoktur.</span></p><p><span>(7) <b>(Ek:RG-27/7/2019-30844)</b> Hizmetlerin tarife
ve fiyatlarını gösteren listeler de bu madde hükmüne göre düzenlenerek asılır.
Hizmetlere ilişkin tarifelerde hizmetin ayırıcı özelliği, tüm vergiler dâhil
satış fiyatı ve bu fiyatın uygulanmaya başlandığı tarihin belirtilmesi
yeterlidir.</span></p><p><span>(8) <b>(Ek:RG-27/7/2019-30844)</b> Yerli üretim logosu
bulunan etiketlerde ve fiyat listelerinde ayrıca üretim yerinin belirtilmesine
gerek yoktur.</span></p>','madde-5');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'6','Etiket zorunluluğu olmayan mallar (3)',6,'article','<p><b><span>Etiket zorunluluğu olmayan mallar <sup>(3)</sup></span></b></p><p id="madde-6"><b><span>MADDE 6 –</span></b><span>
(1) Üzerinde veya ambalajında, etikette aranılan hususlar basılı olarak açıkça
yazılı bulunan mallarla, kitap, dergi ve gazete gibi üzerinde fiyatı
belirtilmiş olan mallarda ve arttırma suretiyle veya özel kanunlarına göre
satışı yapılan mallarda etiket bulundurulması zorunlu değildir.</span></p><p><span>(2) <b>(Ek:RG-11/10/2025-33044)</b> Kitap, dergi ve
gazete gibi malların satış fiyatı bilgisi için elektronik cihazlar da
kullanılabilir. Söz konusu cihazların çalışır halde, kolaylıkla ulaşılabilir
bir noktada olması ve yeterli sayıda bulundurulması zorunludur.</span></p><p><span>(3) Satış fiyatı, ulusal veya uluslararası borsa veya
benzeri kurum ya da kuruluşlarca ya da ticari örf ve adetlere göre belirlenen
ve uygulanan kıymetli taş veya madenlerden yapılmış mallarda da etiket ve liste
koyma zorunluluğu bulunmamakla birlikte bu malların cinslerine göre birim satış
fiyatları; bu Yönetmelik hükümlerine aykırı olmamak üzere, satışa arz edildikleri
işyerinin uygun bir yerinde kolaylıkla görülebilir ve okunabilir bir şekilde
gösterilir. Bu satış fiyatlarına işçilik bedelinin dahil olup olmadığı ayrıca
belirtilir.</span></p>','madde-6');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'7','Etiketin konuluş biçimi ve yeri',7,'article','<p><b><span>Etiketin konuluş biçimi ve yeri</span></b></p><p id="madde-7"><b><span>MADDE 7 – </span></b><span>(1)
Perakende olarak satışa arz edilen mallara konulması zorunlu olan etiketler;
malın niteliğine, malın satışa sunulduğu yerin büyüklüğüne, ticari usul ve
adetlere göre malın veya <b>(Ek ibare:RG-18/2/2022-31754)<sup>(2) </sup></b><u>ambalajının
yahut kaplarının üzerine;</u> aynı nitelikteki mal gruplarının veya raflarının
üzerine konulmak, dikilmek, zımbalanmak, yapıştırılmak, bunlara herhangi bir
bağ ile tutturulmak veya asılmak suretiyle kullanılır.</span></p>','madde-7');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'8','Tarife ve fiyat listesi',8,'article','<p><b><span>Tarife ve fiyat listesi</span></b></p><p id="madde-8"><b><span>MADDE 8 –</span></b><span> <b>(Değişik:RG-11/10/2025-33044)</b>
</span></p><p><span>(1) Hizmetlerin özelliğine ve tüketiciye sunuluş
biçimine göre, tarife ve fiyat listelerine ilişkin belge, levha, pano ve
benzerleri hizmetin sunulduğu işyerinde, ayrıca lokanta, restoran, kafe,
pastane ve benzeri yiyecek ve içecek hizmeti sunulan işyerlerinde ise işyerinin
giriş kapısının önüne, giriş kapısının birden fazla olması durumunda her bir
kapı için ayrı ayrı olacak şekilde ve hizmet sunulan masaların
üstüne, tüketiciler tarafından kolaylıkla görülebilir ve okunabilir şekilde
asılır, takılır veya konulur.</span></p><p><span>(2) Lokanta, restoran, kafe, pastane ve benzeri
yiyecek ve içecek hizmeti sunulan işyerlerindeki masalarda fiyat listeleri
tüketicilere karekod ile de gösterilebilir. Ancak tüketicinin talep
etmesi halinde fiyat listesinin ayrıca verilmesi zorunludur.</span></p><p><span>(3) Hizmete sunulan tüm ürünlerin, tarife ve fiyat
listelerinde yer alması zorunludur.</span></p><p><span>(4) Birinci, ikinci ve üçüncü fıkrada belirtilen
hususlara aykırı hareket edilmesi durumunda, aykırılık sayısının
belirlenmesinde fiyat listelerinde eksik veya hatalı belirtilen ürün sayısı
dikkate alınır.</span></p><p><span>(5) Kamuoyunun aydınlatılması ve tüketicinin fiyatlara
erişebilmesine imkân sağlanması amacıyla; lokanta, restoran, kafe, pastane
ve benzeri yiyecek ve içecek hizmeti sunulan işyerleri, fiyat listelerine
ilişkin verileri kurulacak olan sisteme aktarmakla yükümlüdür. Bu veriler
ilgili kurum, kuruluş ve kamuoyuyla paylaşılabilir. Sisteme veri aktarmakla
yükümlü olan işyerlerine yönelik kriterler ile veri aktarımına
ilişkin usul ve esaslar Bakanlıkça belirlenir. Kriterleri belirlenen işyerleri,
veri aktarımına ilişkin usul ve esasların Bakanlığın resmî internet sitesinde
ilan edilmesine müteakip fiyat listelerini üç ay içerisinde sisteme aktarmak
zorundadır.</span></p><p><span>(6) <b><span>(Değişik:RG-30/1/2026-33153)</span></b>
Tarife ve fiyat listesinde gösterilen fiyatların dışında herhangi bir isim
altında başka bir ücret alınması hâlinde, bunun tarife ve fiyat listesinde
gösterilmesi zorunludur. Ancak lokanta, kafe, restoran, pastane ve benzeri
yiyecek ve içecek hizmeti sunulan işyerlerinde, 22/5/2003 tarihli ve 4857
sayılı İş Kanununun 51 inci maddesi hükmü saklı kalmak kaydıyla; tüketiciden
servis ücreti, masa ücreti, kuver ücreti ve benzeri herhangi bir isim altında
ilave ödeme talep edilemez.</span></p>','madde-8');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'9','Etiket, tarife ve fiyat listelerinin biçim ve kapsamı (4)',9,'article','<p><b><span>Etiket, tarife ve fiyat listelerinin biçim ve kapsamı <sup>(4)</sup></span></b></p><p id="madde-9"><b><span>MADDE 9 –</span></b><span>
(1) Etiketlerin <b>(Ek ibare:RG-18/9/2018-30539)<sup>(1)</sup></b><u>, tarife
ve fiyat listelerinin</u> üzerindeki rakam ve harflerin; okunabilir, düzgün,
eksiksiz, gerçeğe uygun, yeterli büyüklükte ve başka rakam, kelime ve
işaretlerle karışıklığa sebebiyet vermeyecek şekilde olması, yanıltıcı ve
aldatıcı bilgiler içermemesi zorunludur. Etiketlerin <b>(Ek
ibare:RG-18/9/2018-30539)<sup>(1)</sup></b> <u>, tarife ve fiyat listelerinin</u>
tüketiciler tarafından kolaylıkla görülebilecek, okunabilecek ve hangi mala ait
olduğu açıkça belli olacak şekilde konulması gerekir.</span></p><p><span>(2) <b>(Ek:RG-11/10/2025-33044)</b> Açık halde satılan
ürünlerin net miktarı belirlenirken daranın düşürülmesi zorunludur.</span></p><p><span>(3) Tarife ve fiyatları, meslek kuruluşları veya
mevzuatına göre bu konuda yetkili bulunan kurum ya da kuruluşlarca belirlenen
hizmetlere ilişkin tarife ve fiyat listelerini içeren belge, levha, pano ve
benzerleri, bu Yönetmelik hükümlerine aykırı olmamak kaydıyla ilgili kurum ve
kuruluşlarca belirli tip ve ebatta hazırlanabilir.</span></p><p><span>(4) Yurt dışında ifa edilmesi öngörülen paket tur ve
eğitim hizmetleri ile yurt dışına yönelik ulaşım ve konaklama hizmetlerinin
fiyat listeleri hariç olmak üzere, etiket ve listelerde satış fiyatlarının;
‘Türk Lirası’, ‘TL’ veya ‘</span><span data-original-href="http://www.tcmb.gov.tr/yeni/iletisimgm/TLSimge/TLSimge.jp"><i><span><img src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAkAAAAMCAIAAAA/PgD0AAAABGdBTUEAALGPC/xhBQAAAPpJREFUKFNFkM2qRVAUx7enkJmBOimMpZTI5wOYMFH3KJ1bBjIkM3kszAwMjGWKPAKuu9x9OnfVXuu/92/v9bHRvu/XdX2/Xl/PJwjY/vzZcR7oOA44UlVVFEUQ2LZtA4/gCgTHcVzXBaFpGsMwfd/fDNY0TZIkIYRIkozjuK7rcRxvliSJ7/scx9E0naYpz/N5ni/LcrO2bWVZJgiCZdlhGOZ5/lRFhmFAkiAIdF3/nEZR9Hg87npgpmkqigLiPE/wnudVVfWewbIszMDWdYW+uq77Z4DxZADKsrx7wbPbtk1RFPQMoCgK/FkIhyzLBEEIw7BpGpwZ3vwCJEDYBe8v1B8AAAAASUVORK5CYII=" alt="Türk lirası simgesi"></span></i></span><span>’ simgesi şeklinde yazılması zorunludur.</span></p><p><span>(5) Bakanlık, gerektiğinde etiket, tarife ve fiyat
listelerinin, şekil, boyut, cinsleri ile benzeri hususları tespit ve ilan eder.</span></p>','madde-9');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'10','Malın veya hizmetin satış fiyatı',10,'article','<p><b><span>Malın veya hizmetin satış fiyatı</span></b></p><p id="madde-10"><b><span>MADDE 10 –</span></b><span>
(1) Malın satış fiyatı ile kasa fiyatı arasında fark olması durumunda tüketici
lehine olan fiyat uygulanır.</span></p><p><span>(2) Bir malın veya hizmetin miktar, sayı, ebat ve benzeri
farklı birimlerden satışı yapıldığı takdirde, her birime uygulanan fiyatlar,
etiketlerde, tarife ve fiyat listelerinde ayrı ayrı gösterilir.</span></p>','madde-10');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'11','İndirimli satışlar',11,'article','<p><b><span>İndirimli satışlar</span></b></p><p id="madde-11"><b><span>MADDE 11 –</span></b><span>
(1) <b>(Değişik:RG-18/2/2022-31754)<sup>(2) </sup></b>İndirimli satışa konu
edilen mal veya hizmetin indirimli satış fiyatı, indirimden önceki fiyatı,
tarife ve fiyat listeleri ile etiketlerinde gösterilir. <b>(Değişik ikinci ve
üçüncü cümle:RG-11/10/2025-33044)</b> İndirimli satışa konu edilen mal veya
hizmetin indirimden önceki satış fiyatının tespitinde, mal satışlarında
indirimin uygulandığı tarihten önceki on gün içinde uygulanan en düşük fiyatı
esas alınır. Meyve ve sebze gibi çabuk bozulabilen mallar ile hizmetlere
ilişkin etiket, tarife ve fiyat listelerinde indirim miktarı veya oranı
hesaplanırken indirimli fiyattan bir önceki fiyat esas alınır. Bu hususlara
ilişkin ispat külfeti satıcı veya sağlayıcıya aittir.</span></p><p><span>(2) Fiyat indirimine giren mal veya hizmetin etiket,
tarife ve fiyat listelerinde, bu Yönetmeliğe göre yer alması gereken hususlara
ek olarak, indirimli satış fiyatının, bu Yönetmelik hükümlerine aykırı olmamak
üzere malın veya hizmetin indirim öncesi satış fiyatıyla birlikte <b>(Değişik
ibare:RG-27/7/2019-30844)</b> <u>, görülebilir ve okunabilir şekilde</u>
gösterilmesi zorunludur.</span></p><p><span>(3) Bir işletmenin, açılması, devredilmesi, işyeri
adresi veya faaliyet konusu değişikliği nedeniyle yapacağı indirimli satışların
süresi üç ayı, 13/1/2011 tarihli ve 6102 sayılı Türk Ticaret Kanunu hükümlerine
göre tasfiye durumunda ise altı ayı geçemez.</span></p>','madde-11');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'12','Toptan ve perakende satışların birlikte yapıldığı
durumlar',12,'article','<p><b><span>Toptan ve perakende satışların birlikte yapıldığı
durumlar</span></b></p><p id="madde-12"><b><span>MADDE 12 –</span></b><span>
(1) Toptan ve perakende satışların birlikte yapıldığı yerlerde, perakende
satışlar hakkında bu Yönetmelik hükümleri uygulanır.</span></p>','madde-12');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'13','Denetim',13,'article','<p><b><span>Denetim</span></b></p><p id="madde-13"><b><span>MADDE 13 –</span></b><span>
(1) Bakanlık, belediyeler ve ilgili odalar bu Yönetmelik hükümlerinin
uygulanması ve izlenmesine ilişkin işleri yürütmekle görevlidir. Bu Yönetmeliğe
aykırı uygulamaların tespit edilmesi halinde, tespit edilen aykırılık, gereği
yapılmak üzere aykırı uygulamayı yapanın merkezinin bulunduğu valiliğe
gönderilir.</span></p>','madde-13');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'14','Yürürlükten kaldırılan yönetmelik',14,'article','<p><b><span>Yürürlükten kaldırılan yönetmelik</span></b></p><p id="madde-14"><b><span>MADDE 14 –</span></b><span>
(1) 13/6/2003 tarihli ve 25137 sayılı Resmî Gazete’de yayımlanan Etiket, Tarife
ve Fiyat Listeleri Yönetmeliği yürürlükten kaldırılmıştır.</span></p>','madde-14');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'15','Yürürlük',15,'article','<p><b><span>Yürürlük</span></b></p><p id="madde-15"><b><span>MADDE 15 –</span></b><span>
(1) Bu Yönetmelik yayımı tarihinde yürürlüğe girer.</span></p>','madde-15');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'16','Yürütme',16,'article','<p><b><span>Yürütme</span></b></p><p id="madde-16"><b><span>MADDE 16 –</span></b><span> <b>(Değişik:RG-11/10/2025-33044)
</b></span></p><p><span>(1) Bu Yönetmelik hükümlerini Ticaret Bakanı yürütür.</span></p>','madde-16');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'Dipnotlar','Dipnotlar',17,'footnote','<p id="dipnotlar"><span>________________</span></p><p><i>(1)</i><i><span>
</span>Bu değişiklik yayımı tarihinden on beş gün sonra yürürlüğe girer.</i></p><p><i>(2) Bu değişiklik 1/3/2022 tarihinde yürürlüğe girer.</i></p><p><i>(3) 11/10/2025 tarihli ve 33044 sayılı Resmî Gazete’de yayımlanan
değişiklik ile bu maddeye birinci fıkradan sonra gelmek üzere fıkra eklenmiş ve
diğer fıkra buna göre teselsül ettirilmiştir.</i></p><p><i>(4) 11/10/2025 tarihli ve 33044 sayılı Resmî Gazete’de yayımlanan
değişiklik ile bu maddeye birinci fıkradan sonra gelmek üzere fıkra eklenmiş ve
diğer fıkralar buna göre teselsül ettirilmiştir.</i></p><p><i> </i></p>','dipnotlar');
insert into public.legislation_articles(legislation_id,version_id,article_number,article_title,article_order,article_kind,article_html,article_anchor) values(l,v,'Değişiklik tablosu','Resmî Gazete ve değişiklik tarihleri',18,'other','<div id="degisiklik-tablosu">

<table>
 <tbody><tr>
  <td rowspan="5">
  <p><span> </span></p>
  </td>
  <td colspan="2">
  <p><b><span>Yönetmeliğin Yayımlandığı Resmî Gazete’nin</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><b><span>Tarihi</span></b></p>
  </td>
  <td>
  <p><b><span>Sayısı</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>28/6/2014</span></p>
  </td>
  <td>
  <p><span>29044</span></p>
  </td>
 </tr>
 <tr>
  <td colspan="2">
  <p><b><span>Yönetmelikte Değişiklik Yapan Yönetmeliklerin
  Yayımlandığı Resmî Gazetelerin</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><b><span>Tarihi</span></b></p>
  </td>
  <td>
  <p><b><span>Sayısı</span></b></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>1.     
   </span></p>
  </td>
  <td>
  <p><span>18/9/2018</span></p>
  </td>
  <td>
  <p><span>30539</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>2.</span></p>
  </td>
  <td>
  <p><span>27/7/2019</span></p>
  </td>
  <td>
  <p><span>30844</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>3.</span></p>
  </td>
  <td>
  <p><span>18/2/2022</span></p>
  </td>
  <td>
  <p><span>31754</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>4.</span></p>
  </td>
  <td>
  <p><span>19/12/2023</span></p>
  </td>
  <td>
  <p><span>32404</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>5.</span></p>
  </td>
  <td>
  <p><span>11/10/2025</span></p>
  </td>
  <td>
  <p><span>33044</span></p>
  </td>
 </tr>
 <tr>
  <td>
  <p><span>6.     
   </span></p>
  </td>
  <td>
  <p><span>30/1/2026</span></p>
  </td>
  <td>
  <p><span>33153</span></p>
  </td>
 </tr>
</tbody></table>

</div>','degisiklik-tablosu');
if not exists(select 1 from public.legislation_versions where id=v and sha256_hex=encode(extensions.digest(convert_to(full_html,'UTF8'),'sha256'),'hex')) then raise exception 'SHA-256 mismatch'; end if;
if (select count(*) from public.legislation_articles where version_id=v and article_kind='article')<>16 then raise exception 'Missing article'; end if;
update public.legislation_versions set publication_status='published',published_at=now() where id=v;
update public.legislation set current_version_id=v,is_active=true,last_successful_check_at=now(),last_text_change_at=now() where id=l;
insert into public.legislation_update_history(legislation_id,new_version_id,change_status,initiation_source,update_method,approval_status) values(l,v,'first_import','admin','official_html_pdf_verified','not_required');
end $pilot$;
commit;
