# AGENTS.md — TULPAR-MFB (Mobile + Flutter + Backend) Kuralları

> Tüm test dosyaları kök `test/` ve `integration_test/` klasörlerinde tutulur. Backend ve Auth servisleri `lib/core/auth/`, `lib/core/network/`, `lib/core/notifications/` ve `lib/core/logging/` arkasında soyutlanır; UI katmanı doğrudan HTTP istemcisi, `FlutterSecureStorage` veya platform OAuth SDK'larını çağırmaz.

Bu doküman, projede görev alan AI ajanları ve geliştiriciler için temel mimari standartları, görev planlama ve yürütme döngüsünü (`tasks/`), sürekli öğrenme mekanizmasını (`tasks/lessons.md`), kodlama kurallarını, güvenlik politikalarını, kalite standartlarını ve store/production yayınlama gereksinimlerini belirler.

---

## 1. Görev Planlama ve Yürütme (Task Lifecycle & `tasks/todo.md`)

- Üç veya daha fazla adım içeren ya da mimari karar gerektiren her görevde uygulamaya başlamadan önce plan yapın. Plan; kapsamı, varsayımları, riskleri, doğrulama adımlarını ve teknik ayrıntıları içermelidir.
- Planı `tasks/todo.md` dosyasına işaretlenebilir `[ ]` maddeler halinde yazın. Uygulamaya geçmeden önce planın görevi doğru karşıladığını doğrulayın.
- İlerledikçe plan maddelerini `[x]` tamamlandı olarak işaretleyin; her önemli adımda kısa bir üst düzey ilerleme özeti paylaşın.
- Görev tamamlandığında `tasks/todo.md` içindeki tamamlanmış todo maddelerini kaldırın; kalıcı kayıt için yalnızca inceleme/sonuç özetini bırakın.
- Bir adım başarısız olursa, hata ve logları inceleyin; körü körüne devam etmek yerine durup planı güncelleyin.
- Karmaşık olmayan, bariz düzeltmeler için gereksiz planlama yükü oluşturmayın.
- Görev sonunda `tasks/todo.md` dosyasına yapılan değişiklikleri, doğrulama sonuçlarını ve açık kalan noktaları içeren bir inceleme bölümü ekleyin.

---

## 2. Sürekli İyileştirme ve Hata Düzeltme (`tasks/lessons.md`)

- Her oturum başında ve geliştirme öncesinde `tasks/lessons.md` dosyasındaki, bu görevle ilgili dersleri ve mimari kısıtları gözden geçirin.
- Kullanıcıdan gelen her düzeltme veya geri bildirimden sonra `tasks/lessons.md` dosyasını güncelleyin. Aynı hatayı önleyecek açık, uygulanabilir kurallar kaydedin ve etkisiz kuralları iyileştirin.
- Hata raporlarında veya başarısız CI kontrollerinde ek yönlendirme beklemeden logları, hataları ve ilgili testleri inceleyin; kök nedeni giderin.
- Geçici çözümler yerine basit, kalıcı ve minimal etkili düzeltmeleri tercih edin.

---

## 3. Alt-Ajan Kullanımı (Subagent Delegation)

- Araştırma, keşif ve birbirinden bağımsız paralel analizler için alt-ajanları kullanarak ana bağlamı sade tutun.
- Karmaşık işlerde paralel çalışmadan yararlanın; her alt-ajana tek, açık ve odaklı bir sorumluluk verin.
- Küçük veya sıkı bağımlı işlerde koordinasyon maliyeti yaratacak gereksiz delegasyondan kaçının.

---

## 4. Dosya Boyutu, Bölme ve Modülerleştirme Kuralları (Zorunlu / Değişmez)

- **Maksimum 250 Satır Kuralı:** Üretilen dosyalar (`.g.dart`, `.freezed.dart`) hariç hiçbir `.dart` dosyası **250 satırı geçemez**. 200 satıra yaklaşan dosyalar derhal alt parçalara bölünmelidir.
- **Klasör ve İndeksleme Yapısı (Barrel Files):** Parçalanan veya modülerleştirilen her modül için klasör kökünde `index.dart` yer almalı ve kontrollü dışa aktarım sağlanmalıdır.
- **Mantıksal Ayrıştırma:** Parçalama işlemi yapılırken kodlar rastgele değil; `models/`, `widgets/`, `controllers/`, `services/`, `constants/` gibi mantıksal sorumluluklarına göre ayrıştırılmalıdır.
- **Tek Sorumluluk İlkesi (SRP):** Her dosya tek bir widget, model veya mantıksal birimi barındırmalıdır.
- **Helper Metot Yasağı:** `Widget _buildRow()` gibi build metotları yerine `const` constructor destekleyen bağımsız `StatelessWidget` / `ConsumerWidget` sınıfları yazılmalıdır.

---

## 5. Tasarım Kararları ve Tamamlama Ölçütü

- Basit olmayan değişikliklerde uygulamadan önce daha zarif ve daha küçük etkili bir çözüm olup olmadığını değerlendirin. Mevcut çözüm yamalı görünüyorsa, eldeki bilgilerle daha zarif çözümü uygulayın.
- Bir görevi, çalıştığı kanıtlanmadan tamamlandı olarak işaretlemeyin. Uygun testleri çalıştırın, hata loglarını kontrol edin ve doğrulamayı tamamlayın.
- Son teslimden önce çözümün kıdemli bir mobil mühendis incelemesinden geçebilecek sadelik, doğruluk ve sürdürülebilirlikte olup olmadığını değerlendirin.

---

---

# Mobile / Flutter Production Checklist

> Flutter tabanlı mobil uygulamayı production'a almadan önce teknik, mimari, güvenlik, kalite, performans ve mağaza operasyon kontrollerini içeren standart denetim listesi.

---

### 1. Architecture & Project Structure

- **Clean Architecture & Feature-Sliced Yapı:**
  - `lib/core/`: Tema (`theme`), tasarım tokenları, widget'lar (`widgets`), servisler (`services`), ağ (`network`), hata yönetimi (`errors`), depolama (`storage`), analitik (`analytics`), bildirimler (`notifications`) ve izinler (`permissions`).
  - `lib/features/<feature_name>/`: Her modül kendi içinde `data/`, `domain/`, `presentation/` (veya `controllers/`, `views/`, `widgets/`) katmanlarıyla izole edilmelidir.
- **Katman Ayrımı (Layer Separation):** UI, Business Logic (Notifier/Controller) ve Data Layer kesin olarak ayrılmalıdır. UI katmanında doğrudan API veya veritabanı çağrısı yapılamaz.
- **Merkezi Export (Barrel Files):** Klasör köklerindeki `index.dart` dosyaları ile kontrollü export sağlanmalıdır.
- **Environment & Flavor Ayrımı:** `development`, `staging` ve `production` ortamları `AppConfig` ve flavor entry point'leri (`main_development.dart`, `main_staging.dart`, `main_production.dart`) ile yönetilmelidir.
- **Third-Party & Platform İzolasyonu:** Harici SDK'lar (REST API istemcileri, Apple/Google Sign In, Push adapter'ları vb.) doğrudan UI'a bağlanmamalı; `core/` servisleri arkasında soyutlanmalıdır.

---

### 2. Code Quality & Modularity

- **Yüksek Type Safety:** Strict type checking, null safety kurallarına tam uyum ve jenerik türlerin açıkça belirtilmesi zorunludur.
- **Statik Kod Analizi & Lint:** `very_good_analysis` kurallarına tam uyulmalı, kod tabanında 0 warning / 0 error bulunmalıdır.
- **Dead Code & Bağımlılık Temizliği:** Kullanılmayan import'lar, değişkenler, ölü kodlar ve gereksiz bağımlılıklar derhal temizlenmelidir.
- **Debug Log Hijyeni:** Production derlemelerinde doğrudan `print` / `debugPrint` kullanımı yasaktır; `AppLogger` (`appLoggerProvider`) kullanılmalıdır.
- **TODO / FIXME Yönetimi:** TODO ve FIXME ifadeleri kontrolsüz bırakılamaz; ilgili issue veya görevle ilişkilendirilip release öncesi çözülmelidir.

---

### 3. Authentication & Session Management

- **Güvenli Kimlik Doğrulama:** Login/register akışları güvenli token değişimi ve TLS üzerinden yürütülmelidir.
- **Oturum Kapatma (Logout):** Logout işleminde tüm session, auth token'ları, refresh token'lar ve hassas yerel önbellekler temizlenmelidir (invalidation).
- **Token Süresi & Refresh Stratejisi:** Token süresi dolduğunda `BearerAuthInterceptor` üzerinden otomatik ve sessiz refresh mekanizması işletilmelidir.
- **Biyometrik Doğrulama:** Desteklenen cihazlarda Face ID / Touch ID / Fingerprint için `BiometricAuthService` (`local_auth`) kullanılmalıdır.
- **Hesap Silme (Account Deletion):** Store kurallarına uygun olarak kullanıcının hesabını ve tüm ilişkili verilerini uygulama içinden tamamen silebileceği güvenli akış sağlanmalıdır.
- **Sosyal Giriş Kuralları:** Apple ve Google Sign-In entegrasyonlarında güncel store yönergeleri (ör. Apple ID zorunluluğu) eksiksiz uygulanmalıdır.

---

### 4. Authorization & Access Control

- **Server-Side Yetkilendirme:** Tüm rol ve yetki kontrolleri sunucu tarafında doğrulanmalıdır.
- **Resource Ownership:** Kullanıcı yalnızca kendi sahip olduğu kaynaklara erişebilmeli; IDOR / BOLA senaryoları test edilmelidir.
- **Rota Güvenliği:** Yetki gerektiren rotalar GoRouter redirect/guard mekanizmaları ile korunmalı, yetkisiz erişimlerde login ekranına yönlendirilmelidir.

---

### 5. Security & Sensitive Data Protection

- **Zero Hardcoded Secrets:** API anahtarları, client secret'lar ve hassas URL'ler koda gömülemez (`String.fromEnvironment` ile compile-time tanımlanmalıdır).
- **Güvenli Saklama (Secure Storage):** Auth token'ları ve kullanıcı kimlik bilgileri `FlutterSecureStorage` (iOS Keychain / Android EncryptedSharedPreferences) içinde tutulmalıdır. `SharedPreferences` üzerinde plain text saklanamaz.
- **Log ve Ekran Güvenliği:** Production log'larına parola, token veya kişisel veri (PII) yazılamaz. Hassas ekranlarda screenshot ve clipboard güvenliği değerlendirilmelidir.
- **AI Agent Güvenliği:** AI ajanlarına geniş yetki verilmemeli, prompt injection ve manipülasyon risklerine karşı girdi doğrulama uygulanmalıdır.

---

### 6. Dependency & Supply Chain Security

- **Sürüm Kontrolü & Lockfile:** Bağımlılıklar `pubspec.yaml` içinde kontrollü tanımlanmalı ve `pubspec.lock` daima repo ile sürüm kontrolünde tutulmalıdır.
- **Güvenlik Taraması & Denetim:** Bilinen güvenlik açığı barındıran paketler kullanılmamalı; CI süreçlerinde bağımlılık denetimi yapılmalıdır.
- **SDK Gizlilik Etkisi:** Eklenen her third-party kütüphanenin Apple Privacy Manifest ve Google Data Safety etkileri incelenmelidir.

---

### 7. API & Network Management

- **Merkezi HTTP İstemcisi:** Ağ istekleri `ApiClient` (Dio) üzerinden yapılmalı; timeout (`connectTimeout`, `receiveTimeout`), retry ve yetkilendirme interceptor'ları ile yönetilmelidir.
- **Fail-Safe & Safe Parsing:** Ağ veya JSON parsing hataları uygulamayı çökertmemeli; sonuçlar `Result<T>` veya `Failure` modelleri ile güvenle dönmelidir.
- **İstek İptali (Request Cancellation):** Sayfadan ayrılma veya yeni arama senaryolarında gereksiz ağ trafiğini önlemek için `CancelToken` desteği sunulmalıdır.
- **Ağ Durumu İzleme:** Çevrimdışı ve yavaş ağ durumları izlenmeli, kullanıcıya uygun geri bildirim verilmelidir.

---

### 8. Permissions (İzin Yönetimi)

- **Just-in-Time İzinler:** İzinler (kamera, galeri, konum, bildirim vb.) uygulama açılışında topluca istenemez; yalnızca ihtiyaç anında istenmelidir.
- **Açıklayıcı Ön Bilgilendirme (Rationale UI):** Sistem izin diyaloğu öncesinde kullanıcıya iznin neden gerektiği modal/sheet ile açıklanmalıdır.
- **İzin Reddi Yönetimi:** Kullanıcı izin vermediğinde alternatif akış ve gerekirse ayarlara (`openAppSettings`) yönlendirme sunulmalıdır.
- **Manifest / Info.plist Uyumu:** Kullanılmayan izinler kaldırılmalı, kullanılanların açıklama metinleri store standartlarına uygun olmalıdır.

---

### 9. Privacy & Legal Compliance

- **Yasal Bağlantılar:** Gizlilik Politikası (Privacy Policy), Kullanım Koşulları (Terms of Service) ve EULA bağlantıları erişilebilir olmalıdır.
- **Store Data Safety & Privacy Manifest:** Apple App Store Privacy Nutrition Labels ve Google Play Data Safety beyanları uygulamanın gerçek veri toplama davranışıyla birebir eşleşmelidir. `ios/Runner/PrivacyInfo.xcprivacy` mevcut olmalıdır.
- **Kullanıcı Takibi (ATT):** iOS'ta kullanıcı verisi takibi yapılıyorsa App Tracking Transparency (ATT) izni doğru yönetilmelidir.

---

### 10. UI / UX & Design System

- **Design Tokens & Hardcoded Değer Yasağı:**
  - Doğrudan `Color(0xFF...)` veya keyfi sayısal boşluk/font tanımlamak yasaktır.
  - Renkler: `Theme.of(context).colors` veya `AppColors`
  - Boşluklar & Yarıçaplar: `Theme.of(context).spacing` veya `AppSpacingTheme` (ve `Gap`)
  - Tipografi: `Theme.of(context).textTheme`
- **Klavye & Form Duyarlılığı:** Form ve metin girişi barındıran scroll edilebilir ekranlarda `AppKeyboardAwareScrollView` ve `AppKeyboardDismissOnTap` kullanılmalıdır.
- **UI Durumları (State Handling):** Her ekranda loading (`AppSkeletonLoader`, `AppLoadingIndicator`), empty (`AppEmptyState`) ve error (`AppErrorState`) durumları eksiksiz tasarlanmalıdır.
- **Modern UI Bileşenleri:** Modal ve bottom sheet'lerde `AppBottomSheetShell`, `AppModal`, `AppActionSheet` kullanılmalıdır.
- **Buton ve Etiket Metin Duyarlılığı (No Text Wrap / Overflow):** Butonlar (`AppButton`, `AppButtonGroup`, `AppModalActionButton`, `AppChip`, `AppSegmentedControl`) içindeki metinler asla ikiye katlanamaz (wrap olamaz) veya butondan taşamaz. Metinler `maxLines: 1`, `softWrap: false`, `overflow: TextOverflow.ellipsis` ve `FittedBox(fit: BoxFit.scaleDown)` ile sarmalanmalı; dar alanlarda veya farklı dil/font boyutlarında buton içine tek satırda ve ölçeklenerek kusursuz sığmalıdır.
- **İşlevsiz İçerik Yasağı:** “Coming Soon” gibi işlevsiz ekranlar, sahte/placeholder veriler veya boş sayfalar bulunmamalıdır.

---

### 11. Accessibility (Erişilebilirlik - a11y)

- **Ekran Okuyucu Desteği:** Kritik butonlar, ikonlar ve form alanları `Semantics` veya anlamlı `tooltip`/`semanticLabel` ile donatılmalıdır.
- **Dynamic Type & Font Scaling:** Kullanıcı sistem font boyutunu büyüttüğünde ekranlarda taşma (overflow) yaşanmamalı; `Flexible`, `Expanded` ve scroll yapıları doğru kullanılmalıdır.
- **Renk Kontrastı:** Metin ve arka plan kontrastı WCAG AA standartlarına uygun olmalı; bilgi yalnızca renkle değil ikon/metin desteğiyle aktarılmalıdır.
- **Dokunma Alanı (Touch Target):** Tıklanabilir alanlar minimum **44x44 pt** olmalıdır. Mikro etkileşimler için `AppPressable` veya temalı `InkWell` kullanılmalıdır.
- **Reduced Motion:** Sistem animasyon azaltma tercihine (`MediaQuery.of(context).disableAnimations`) saygı duyulmalıdır.

---

### 12. Device & OS Compatibility

- **Ekran Boyutları & Yönü:** Küçük ekranlar, büyük ekranlar, tabletler ve yatay/dikey (portrait/landscape) yönelimler doğru ölçeklenmelidir.
- **Safe Area & Dynamic Island:** Notch, cutout, Dynamic Island ve alt home indicator alanları `SafeArea` ile tam uyumlu olmalıdır.
- **Dark Mode Desteği:** Tüm bileşenler aydınlık (Light) ve karanlık (Dark) mod temalarına eksiksiz uyum sağlamalıdır.
- **Minimum OS Desteği:** Desteklenen tüm iOS ve Android sürümlerinde uyumluluk korunmalıdır.

---

### 13. App Lifecycle & State Management

- **Lifecycle Senaryoları:** Cold start, warm start, background ↔ foreground geçişleri ve app kill sonrası durumlar test edilmelidir.
- **State Yönetimi (Riverpod & Freezed):**
  - Provider ve Notifier tanımlamalarında `@riverpod` Riverpod Generator kullanılmalıdır.
  - State sınıfları `@freezed` annotasyonu ile immutable olarak tanımlanmalıdır.
  - Widget'lar içinde iş mantığı veya veri mutasyonu yapılamaz; işlemler notifier üzerinden yürütülmelidir.
- **Bellek Yönetimi:** İhtiyaç duyulmayan durumlar için `autoDispose` provider yapıları kullanılmalı, listener sızıntıları önlenmelidir.

---

### 14. Performance & Resource Management

- **Başlatma Süresi:** Startup ve cold start süreleri minimumda tutulmalıdır.
- **Jank & Frame Drop:** Ağır hesaplamalar UI thread'i bloklamamalı (gerektiğinde `compute` / `Isolate` kullanılmalıdır).
- **Görsel Optimizasyonu:** Ağ görselleri `CachedNetworkImage` ile önbelleğe alınmalı, boyutlar optimize edilmelidir.
- **Yeniden Çizimler (Re-renders):** `const` constructor kullanımı yaygınlaştırılmalı, gereksiz widget rebuild'leri önlenmelidir.
- **Pil & Veri Tüketimi:** Arka plan görevleri ve gereksiz ağ istekleri optimize edilmelidir.

---

### 15. Offline Behaviour & Local Storage

- **Offline Durum Yönetimi:** Bağlantı yokken kullanıcı bilgilendirilmeli (`AppEmptyState` / offline banner).
- **Yerel Depolama (Caching):** Kritik yerel veriler `LocalDatabase` (sqflite) veya `AppPreferences` üzerinde güvenle önbelleğe alınmalıdır.
- **Senkronizasyon & Çakışma:** Bağlantı geri geldiğinde veri senkronizasyonu sağlanmalı ve duplicate request riski kontrol edilmelidir.

---

### 16. Error Handling & Crash Monitoring

- **Merkezi Hata Yakalama:** `bootstrap.dart` içinde `FlutterError.onError`, `PlatformDispatcher.instance.onError` ve `runZonedGuarded` ile tüm uncaught hatalar yakalanıp `ErrorReporter` ve `AppLogger`'a iletilmelidir.
- **Kullanıcı Dostu Hata Mesajları:** Teknik hata kodları yerine kullanıcıya anlaşılır ve aksiyon alınabilir mesajlar sunulmalıdır.
- **Kritik Hata Bildirimleri:** Kritik crash artışları ve ödeme hataları izlenebilir olmalıdır.

---

### 17. Push Notifications

- **Lifecycle & Token Yönetimi:** Bildirim device token yaşam döngüsü backend API ile senkron yönetilmeli, logout durumunda cihaz token'ı sunucudan silinmelidir.
- **Arka Plan İşleyicisi:** Kullanılan push adapter'ının (APNs, WebPush, OneSignal vb.) arka plan işleyicisi izole olarak tanımlanmalı ve başlatılmalıdır.
- **Güvenli Payload & Yönlendirme:** Bildirim payload'larında hassas veri taşınmamalı; bildirime tıklandığında type-safe router ile hedef ekrana gidilmelidir.

---

### 18. Deep Links & Universal Links

- **Tip Güvenli Rotalar (Type-Safe Routes):** Sayfa geçişlerinde string URL veya raw path'ler yerine `@TypedGoRoute` ve `@TypedStatefulShellRoute` sınıfları (`HomeRouteData().go(context)`) kullanılmalıdır.
- **Tab State Koruması:** Alt sekme (bottom navigation bar) akışları `StatefulShellRoute` ile yönetilmeli, tab değişimlerinde sayfa durumları korunmalıdır.
- **Merkezi Router & Universal Links:** Universal Links / App Links GoRouter üzerinden çözülmelidir.
- **Yetkilendirme & Guard:** Giriş gerektiren deep link akışları redirect kuralları ile korunmalıdır.
- **Fallback Desteği:** Geçersiz linkler için `NotFoundScreen` fallback'i sunulmalıdır.

---

### 19. Payments & Subscriptions (IAP)

- **Fiyat ve Abonelik Şeffaflığı:** Paywall ekranlarında fiyat, faturalandırma dönemi ve abonelik koşulları açıkça belirtilmelidir.
- **Restore Purchases:** Store gereksinimi olarak "Satın Almaları Geri Yükle" butonu paywall'da bulunmalıdır.
- **Yasal Bağlantılar:** Paywall üzerinde EULA / Terms of Service ve Privacy Policy bağlantıları yer almalıdır.
- **Doğrulama & Entitlement:** Satın alma ve restore sonrası haklar (entitlements) doğru güncellenmeli; duplicate purchase engellenmelidir.

---

### 20. Content & Localization (l10n)

- **Hardcoded Metin Yasağı:** Kullanıcıya gösterilen hiçbir metin koda gömülü yazılamaz; `context.l10n.*` (veya `AppLocalizations`) üzerinden okunmalıdır.
- **Dil Dosyası Senkronizasyonu:** `app_en.arb` ve `app_tr.arb` (ve desteklenen tüm diller) senkron tutulmalı; eksik anahtar bırakılmamalıdır.
- **Yerel Formatlama:** Tarih, saat, sayı ve para birimi `intl` paketi ile kullanıcının seçili locale değerine uygun formatlanmalıdır.

---

### 21. Analytics & Product Tracking

- **İzole Analitik Servisi:** Kullanıcı etkileşimleri ve dönüşüm funnel event'leri `AnalyticsService` üzerinden takip edilmelidir.
- **Gizlilik & Consent Uyumu:** Analitik verilerinde PII (parola, e-posta, kart no vb.) taşınamaz; kullanıcı rıza kurallarına uyulmalıdır.

---

### 22. Testing & Quality Assurance (QA)

- **Birim (Unit) Testleri:** Data mapping, utility fonksiyonları, repository ve controller/notifier iş mantıkları izole test edilmelidir.
- **Widget & Component Testleri:** `lib/core/widgets` bileşenleri ve feature ekranlarının farklı durumları (loading, success, error, empty) widget testleri ile doğrulanmalıdır.
- **Entegrasyon & Smoke Testleri:** Kritik akışlar (login, navigasyon, ödeme akışı) release build öncesinde smoke test ile doğrulanmalıdır.

---

### 23. CI/CD & Deployment Pipeline

- **Otomatik Denetim Akışı:**
  ```text
  PR / Commit ➔ Lint & Static Analysis ➔ Unit & Widget Tests ➔ Build Verification ➔ Security Scan
  ```
- **Güvenli Signing Yönetimi:** Keystore, provisioning profile ve sertifikalar güvenli CI/CD secret kasalarında yönetilmelidir.

---

### 24. App Store Yayınlama Standartları

- **Demo / Reviewer Hesabı:** İnceleme ekibinin tüm özellikleri test edebilmesi için çalışan bir demo hesap hazır bulundurulmalıdır.
- **Apple Kuralları Uyumu:** Account deletion, Privacy Policy, ATT izinleri ve Apple Login zorunlulukları eksiksiz sağlanmalıdır.
- **Red Riski Önleme:** Uygulama açılışta çökmemeli, sahte veya placeholder veri içermemeli ve salt bir webview sarmalayıcısı olmamalıdır.

---

### 25. Google Play Yayınlama Standartları

- **Data Safety Formu:** Toplanan ve paylaşılan veriler beyanlarla birebir uyuşmalıdır.
- **Target SDK & 64-Bit:** Google Play güncel Target SDK ve platform gereksinimlerine tam uyulmalıdır.
- **Pre-Launch Raporu:** Play Console Pre-launch test raporlarındaki ANR ve çökme uyarıları kontrol edilmelidir.

---

### 26. Production Release & Rollout

- **Release Build & Environment Doğrulaması:** Release build'in `Flavor.production` ile derlendiği ve production API endpoint'lerini kullandığı doğrulanmalıdır.
- **Aşamalı Yayın (Staged / Phased Rollout):** Canlıya alımlar aşamalı rollout ile başlatılmalı; ilk aşamalarda crash ve hata raporları anlık izlenmelidir.
- **Rollback Stratejisi:** Kritik bir regresyon durumunda rollback planı hazır bulundurulmalıdır.

---

## 27. Kod Üretimi & Zorunlu Doğrulama İş Akışı

Herhangi bir kod ekleme, silme veya refactoring işleminden sonra mutlaka aşağıdaki 3 adım sırasıyla çalıştırılmalı ve **0 hata** ile tamamlanmalıdır:

1. **Code Generation:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
2. **Statik Kod Analizi:**
   ```bash
   flutter analyze
   ```
3. **Birim & Widget Testleri:**
   ```bash
   flutter test
   ```
   _(Alternatif olarak tüm adımları tek seferde çalıştırmak için `make quality` veya `sh scripts/quality.sh`, yeni modül üretmek için `sh scripts/new_feature.sh <ad>` kullanabilirsiniz.)_
