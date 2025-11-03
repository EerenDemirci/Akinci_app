## Yenİ Proje Değişiklik Özeti (Kullanıcı Cevapları)

### 1) Ekranlar ve Navigasyon
- Navbar sekmeleri (5 adet):
  - 0: Ana Sayfa → path: `/`
  - 1: Hızlı Satış → path: `/fast-sale`
  - 2: Fatura Oluştur → path: `/new-invoice`
  - 3: Muhasebe Raporu → path: `/accounting-report`
  - 4: Gün Sonu Raporu → path: `/daily-report`
- Üst çubuk: sol çizgi ikon «sidebar aç», ortada aktif sayfa adı, sağda bildirim ikonu. Tüm sayfalar bu üst çubuk ve alt navbar ile sarılı.
- Yeni sayfalar/modallar: Görsellerde yer alan çok sayıda yeni ekran ve modal var; kodlarda da eklemeler olabilir.

### 2) Tasarım
- Renkler: Light mode aktif, palet görsellerdeki gibi. Dark mode daha sonra eklenecek.
- Font: Değişmedi. İkonların bir kısmı değişti. Özel font eklenmedi.
- Platform: Mobil odaklı.

### 3) API
- Birçok sayfanın API'leri değişti. Yeni dosyalarda varsa oradan kullanılacak, yoksa yeniden yazılacak.

### 4) Bildirim/Deep Link
- Bu başlıklarda teknik detay verilmedi; yapı tarafını asistan netleştirecek.

### 5) Başlangıç Akışı
- Splash → kaydırmalı buton → Login (kayıt da olacak ama sonra) → Ana sayfa → navbar sekmeleri sırayla → sidebar ve oradaki sayfalar.
- Offline ekran şu an yok (ileride eklenecek).

### 6) Hedef
- Tüm tasarımların yeni haline uygun çalışması. Yeni kodlar okunup bozulmuş yerler tespit edilecek, görsellere göre ve kullanıcı cevaplarıyla adım adım düzeltilecek.


