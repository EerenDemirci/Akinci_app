# Proje Capabilities Dokümantasyonu

Bu doküman, Easytrade Hızlı Satış projesinde kullanılan tüm capabilities, permissions ve features'ları içermektedir.

---

## 📱 iOS Capabilities

### 1. **Push Notifications**
- **Durum**: ✅ Kullanılıyor
- **Paket**: `firebase_messaging: ^15.0.0`
- **Kullanım**: Firebase Cloud Messaging ile push notification gönderimi ve alımı
- **Not**: `Runner.entitlements` dosyasında şu anda kapatılmış durumda (Personal Team için). Şirket team'ine geçince aktif edilmeli.

```xml
<!-- Runner.entitlements dosyasında eklenmeli: -->
<key>aps-environment</key>
<string>development</string> <!-- veya production -->
```

### 2. **Sign in with Apple**
- **Durum**: ✅ Kullanılıyor
- **Paket**: `sign_in_with_apple: ^7.0.1`
- **Kullanım**: Apple ile giriş yapma özelliği
- **Dosya**: `lib/src/features/Auth/data/service/service.dart`
- **Not**: `Runner.entitlements` dosyasında şu anda kapatılmış durumda. Şirket team'ine geçince aktif edilmeli.

```xml
<!-- Runner.entitlements dosyasında eklenmeli: -->
<key>com.apple.developer.applesignin</key>
<array>
    <string>Default</string>
</array>
```

### 3. **Associated Domains**
- **Durum**: 🔄 Potansiyel kullanım
- **Kullanım**: Deep linking için kullanılabilir
- **Not**: Şu anda `app_links` paketi kullanılıyor ancak Associated Domains capability'si eklenmemiş.

### 4. **Background Modes**
- **Durum**: 🔄 Önerilen
- **Kullanım**: Firebase Messaging için background notification handling
- **Not**: Push notification'ların arka planda işlenmesi için gerekli olabilir.

```xml
<!-- Info.plist'e eklenebilir: -->
<key>UIBackgroundModes</key>
<array>
    <string>remote-notification</string>
</array>
```

---

## 🔐 iOS Permissions (Info.plist)

### 1. **Camera Usage**
- **Key**: `NSCameraUsageDescription`
- **Durum**: ✅ Tanımlı
- **Açıklama**: "Access to the camera is required to take a profile photo and photograph items."
- **Kullanım**: Profil fotoğrafı çekme ve ürün fotoğraflama

### 2. **Photo Library Add Usage**
- **Key**: `NSPhotoLibraryAddUsageDescription`
- **Durum**: ✅ Tanımlı
- **Açıklama**: "Access to the photo library is required to save taken photos."
- **Kullanım**: Çekilen fotoğrafları kaydetme

### 3. **Photo Library Usage** (Okuma için)
- **Key**: `NSPhotoLibraryUsageDescription`
- **Durum**: ❌ Tanımlı değil
- **Not**: Galeriden fotoğraf seçmek için gerekli olabilir. Şu anda `image_picker` paketi kullanılıyor ancak bu permission tanımlı değil.

**Önerilen ekleme:**
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>Access to the photo library is required to select photos.</string>
```

---

## 🤖 Android Permissions (AndroidManifest.xml)

### 1. **Camera Permission**
- **Permission**: `android.permission.CAMERA`
- **Durum**: ✅ Tanımlı
- **Kullanım**: Kamera ile fotoğraf çekme

### 2. **Storage Permissions**
- **Permissions**: 
  - `android.permission.READ_EXTERNAL_STORAGE` (maxSdkVersion: 32)
  - `android.permission.READ_MEDIA_IMAGES`
  - `android.permission.READ_MEDIA_VIDEO`
  - `android.permission.WRITE_EXTERNAL_STORAGE` (maxSdkVersion: 29)
- **Durum**: ✅ Tanımlı
- **Kullanım**: Medya dosyalarını okuma ve yazma

### 3. **Internet Permission**
- **Permission**: `android.permission.INTERNET`
- **Durum**: ✅ Tanımlı (otomatik)
- **Kullanım**: Network işlemleri için

---

## 🔥 Firebase Services

### 1. **Firebase Authentication**
- **Durum**: ✅ Aktif
- **Paket**: `firebase_auth: ^5.5.2`
- **Özellikler**:
  - Email/Password authentication
  - Google Sign-In (`google_sign_in: ^6.2.1`)
  - Apple Sign-In (`sign_in_with_apple: ^7.0.1`)

### 2. **Firebase Cloud Messaging (FCM)**
- **Durum**: ✅ Aktif
- **Paket**: `firebase_messaging: ^15.0.0`
- **Kullanım**: Push notification gönderimi ve alımı
- **Not**: iOS için notification permission'ı runtime'da isteniyor

### 3. **Firebase Analytics**
- **Durum**: ✅ Aktif
- **Paket**: `firebase_analytics: ^11.3.0`
- **Kullanım**: Kullanıcı davranış analizi

### 4. **Firebase Crashlytics**
- **Durum**: ✅ Aktif
- **Paket**: `firebase_crashlytics: ^4.1.0`
- **Kullanım**: Crash reporting

### 5. **Cloud Firestore**
- **Durum**: ✅ Aktif
- **Paket**: `cloud_firestore: ^5.4.0`
- **Kullanım**: NoSQL veritabanı

### 6. **Firebase Remote Config**
- **Durum**: ✅ Aktif
- **Paket**: `firebase_remote_config: ^5.1.0`
- **Kullanım**: Uzaktan konfigürasyon yönetimi

---

## 🔗 Deep Linking

### 1. **App Links (Android)**
- **Durum**: ✅ Yapılandırılmış
- **Paket**: `app_links: ^6.4.0`
- **URL Scheme**: `https://easytrade.app`
- **Dosya**: `android/app/src/main/AndroidManifest.xml`
- **Auto Verify**: ✅ Etkin (`android:autoVerify="true"`)

### 2. **URL Schemes (iOS)**
- **Durum**: ✅ Yapılandırılmış
- **Schemes**: 
  - `com.googleusercontent.apps.571681980851-6j7lt4u08gaoev3pu64uc70p9h0uiv27` (Google Sign-In)
  - `synclist` (Custom scheme)
- **Dosya**: `ios/Runner/Info.plist`

---

## 📦 Diğer Özellikler ve Paketler

### 1. **Screenshot Protection**
- **Paket**: `no_screenshot: ^0.3.1`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Ekran görüntüsü almayı engelleme

### 2. **Text to Speech**
- **Paket**: `flutter_tts: ^3.8.5`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Metin okuma

### 3. **Speech Recognition (Google Speech)**
- **Paket**: `google_speech: ^4.1.0`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Ses tanıma

### 4. **Image Picker**
- **Paket**: `image_picker: ^1.1.2`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Kamera ve galeri erişimi

### 5. **Local Notifications**
- **Paket**: `flutter_local_notifications: ^19.0.0`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Yerel bildirimler

### 6. **Secure Storage**
- **Paket**: `flutter_secure_storage: ^9.2.4`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Güvenli veri saklama (token'lar vb.)

### 7. **WebView**
- **Paket**: `webview_flutter: ^4.8.0`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Web içerik gösterimi

### 8. **Stripe Payment**
- **Paket**: `flutter_stripe: ^11.4.0`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Ödeme işlemleri

### 9. **Share Plus**
- **Paket**: `share_plus: ^7.2.2`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: İçerik paylaşımı

### 10. **URL Launcher**
- **Paket**: `url_launcher: ^6.3.1`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Harici link açma

### 11. **Permission Handler**
- **Paket**: `permission_handler: ^11.3.1`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Runtime permission yönetimi

### 12. **Device Info**
- **Paket**: `device_info_plus: ^10.1.2`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: Cihaz bilgileri

### 13. **Connectivity Plus**
- **Paket**: `connectivity_plus: ^6.1.4`
- **Durum**: ✅ Kullanılıyor
- **Kullanım**: İnternet bağlantı kontrolü

---

## ⚠️ Önemli Notlar

### iOS için:
1. **Personal Team Sınırlamaları**: 
   - Şu anda `Runner.entitlements` dosyası boş (Personal Team için capabilities kapatılmış)
   - Push Notifications, Sign in with Apple ve Associated Domains **Personal Team'de desteklenmiyor**
   - Şirket team'ine geçince bu capabilities aktif edilmeli

2. **Eksik Permission**: 
   - `NSPhotoLibraryUsageDescription` eklenmeli (galeri okuma için)

### Android için:
- Tüm gerekli permissions tanımlı görünüyor
- Min SDK: 29
- Target SDK: Flutter'ın varsayılan değeri

---

## 📝 Yapılması Gerekenler

### iOS:
1. [ ] Şirket Apple Developer Team'ine geçildiğinde `Runner.entitlements` dosyasına ekleme yapılmalı:
   - Push Notifications capability
   - Sign in with Apple capability
   - Associated Domains (gerekirse)
   
2. [ ] `Info.plist`'e `NSPhotoLibraryUsageDescription` eklenmeli

3. [ ] `Info.plist`'e `UIBackgroundModes` eklenebilir (remote-notification)

### Android:
- ✅ Tüm gerekli permissions mevcut

---

## 📚 Kaynak Dosyalar

- iOS Entitlements: `ios/Runner/Runner.entitlements`
- iOS Info.plist: `ios/Runner/Info.plist`
- Android Manifest: `android/app/src/main/AndroidManifest.xml`
- Firebase Config: `android/app/google-services.json` ve `ios/Runner/GoogleService-Info.plist`
- Package Dependencies: `pubspec.yaml`

---

**Son Güncelleme**: Proje analizi sonucu oluşturulmuştur.
**Versiyon**: 1.0.0

