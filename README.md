# 🚀 TULPAR-MFB (Mobile + Flutter + Backend Production Template)

> [!IMPORTANT]
> **Hızlı Sürüm Yönetimi:** Uygulamanızı otomatik olarak versiyonlamak, changelog güncellemek ve GitHub'a tag basmak için şu komutu kullanın:
> `sh scripts/release.sh`

**TULPAR-MFB (Mobile + Flutter + Backend)**; TULPAR şablon ailesinin **PostgreSQL kullanan Node.js (`TULPAR-BN`), Rust, Go veya Python REST/JWT backend servisleriyle** tam uyumlu, Firebase bağımlılığı olmayan, ölçeklenebilir ve test edilebilir mobil uygulama iskeletidir.

---

## 🔌 Backend & Auth Entegrasyonu

### 1. API Base URL & Auth Modları (`AppConfig`)

Geliştirme ortamında varsayılan olarak yerel REST API adresi `http://localhost:3001/api/v1` hedeflenir. `--dart-define` ile çalışma zamanında değiştirilebilir:

```bash
# Yerel Demo Auth olmadan gerçek REST/PostgreSQL Backend ile çalıştırma (ör. TULPAR-BN)
flutter run --flavor development -t lib/main_development.dart \
  --dart-define=USE_REST_AUTH=true \
  --dart-define=API_BASE_URL=http://localhost:3001/api/v1
```

_Not: `Flavor.development` altında `API_BASE_URL` ve `USE_REST_AUTH` verilmezse `DemoAuthGateway` (`tulpar-mfb-demo-user`) ile offline/demo akışları test edebilirsiniz._

### 2. Altyapı Modülleri

- **Auth (`lib/core/auth/`):** `RestAuthGateway` (`/auth/login`, `/auth/register`, `/auth/me`, `/auth/refresh`, `/auth/logout`, `/auth/oauth/google`, `/auth/oauth/apple`), `SecureAuthTokenStore` (`flutter_secure_storage`) ve Riverpod `authUserProvider`. `TULPAR-BN` `{ success, data: { user, tokens } }` zarfını ve düz JWT yanıtlarını destekler.
- **Network (`lib/core/network/`):** `BearerAuthInterceptor` her isteğe JWT `Authorization: Bearer <token>` ekler, `401` durumunda eşzamanlı istekleri tek bir refresh çağrısında birleştirerek token yeniler ve başarısız olursa oturumu sıfırlar.
- **Push & Observability (`lib/core/notifications/`, `lib/core/logging/`, `lib/core/analytics/`):** Vendor-bağımsız `PushNotificationService`, `ErrorReporter` ve `AnalyticsService` arayüzleri; istediğiniz provider (APNs, WebPush, OneSignal, Sentry vb.) ile uyarlanabilir.

---

## 🛠 Teknoloji Yığını (Tech Stack)

Uygulama, modern Flutter ekosisteminin en güçlü ve güncel araçlarını kullanır:

- **Framework:** Flutter `3.32.4` / Dart `3.8.1`
- **Durum Yönetimi (State):** `flutter_riverpod` (v3.x) + Code Generation
- **Navigasyon:** `go_router` + `go_router_builder` (Tip güvenli rota yönetimi)
- **Kimlik Doğrulama:** `RestAuthGateway` (JWT Access/Refresh) + `flutter_secure_storage` + Google / Apple OAuth token köprüsü
- **Push Bildirimleri:** Vendor-bağımsız `PushNotificationService` arayüzü
- **İzin Yönetimi:** `permission_handler` etrafında core permission abstraction
- **Ağ Katmanı:** `dio` (`BearerAuthInterceptor`, retry, hata eşleştirme ve REST API yönetimi)
- **Observability:** `AppLogger`, `ErrorReporter` ve `AnalyticsService` adaptörleri
- **Güvenli Depolama:** `flutter_secure_storage` ve `sqflite` local database abstraction
- **Veri Modelleme:** `freezed` & `json_serializable` (Immutable sınıflar)
- **Yerel Depolama:** `shared_preferences`
- **Analiz & Standartlar:** `very_good_analysis`

---

## 🏗 Mimari Yapı (Architecture)

Proje, **template-first** bir yapı izler. Amaç domain mantığını erken kilitlemek değil, yeni bir ürünün temiz bir iskeletle hızlıca başlatılmasını sağlamaktır.

### Klasör Yapısı

- **`lib/app/`**: Router, app shell ve kök `MaterialApp` konfigürasyonu.
- **`lib/bootstrap/`**: Async başlangıç, provider override ve error reporting.
- **`lib/core/`**: Her projede tekrar kullanılabilen yapı taşları; preferences, startup state, localization, theme, logging, network ve reusable services.
- **`lib/features/`**: Domain bağımsız ekranlar, demo yüzeyleri ve örnek akışlar.
- **`lib/shared/`**: Proje geneline açık bağımsız layout ve yardımcı bileşenler.

### Uygulama Akışı

- `main_*.dart` entrypoint -> `bootstrap()` -> `ProviderScope` override'ları -> `FlutterTemplateApp`
- Başlangıç akışı `splash` ekranında tamamlanır, sonra onboarding durumu kontrol edilir.
- Auth akışı `RestAuthGateway` ve `SecureAuthTokenStore` üzerinden yürür; access/refresh JWT token yaşam döngüsü `BearerAuthInterceptor` ile otomatik yönetilir.
- Uzak version config sağlanırsa uygulama açılışta force-update ekranına düşebilir.
- Reusable shell, bottom navigation ve typed routes ile yönetilir.
- Settings tarafı theme, locale, notification ve local reset gibi genel app state'lerini yönetir.

---

## 🎨 Tasarım Sistemi (Design System)

Proje, özelleştirilmiş ve platform duyarlı bir tasarım sistemi üzerine inşa edilmiştir:

- **Duyarlı Layout:** `lib/core/theme/app_layout.dart` altında hem iOS hem de Android cihazlar için optimize edilmiş 4 sütunlu duyarlı grid sistemi.
- **Design Tokens:** Renk paletleri, tipografi (`google_fonts`), gölgeler ve boşluklar (`app_spacing.dart`) merkezi olarak yönetilir.
- **Micro-Animations:** `flutter_animate` ile zenginleştirilmiş kullanıcı deneyimi.

---

## 🚀 Komutlar & Kullanım

### Ortam Bazlı Çalıştırma

Uygulamayı doğrudan `main.dart` üzerinden çalıştırmayın. Her zaman ilgili ortamı (flavor) belirtin:

```bash
# Geliştirme Ortamı
flutter run --flavor development -t lib/main_development.dart

# Test Ortamı
flutter run --flavor staging -t lib/main_staging.dart

# Canlı Ortam
flutter run --flavor production -t lib/main_production.dart
```

Ortam değişkenleri `--dart-define` ile override edilebilir:

```bash
flutter run --flavor development -t lib/main_development.dart \
  --dart-define=API_BASE_URL=https://dev.example.com
```

### Kod Üretimi (Code Generation) & Makefile

```bash
make bootstrap   # pub get + build_runner
make codegen     # dart run build_runner build --delete-conflicting-outputs
make quality     # codegen + format + analyze + test
```

Yeni feature iskeleti üretmek için `sh scripts/new_feature.sh <feature_name>` script'ini kullanabilirsiniz.

### Sürüm Yönetimi (Release Automation)

Uygulamanızı paketlemeye hazır hale getirmek için:

```bash
sh scripts/release.sh
```

_Bu komut; Git geçmişini analiz eder, sürümü artırır, `CHANGELOG.md`'yi günceller ve GitHub'a tag basarak push eder. Varsayılan olarak işlemden önce onay ister._

Önizleme almak veya CI içinde onaysız çalıştırmak için:

```bash
sh scripts/release.sh --dry-run
sh scripts/release.sh --yes
```

### CI Kalite Kapıları

GitHub Actions workflow'u `.github/workflows/flutter-ci.yml` altında yer alır.
Pull request ve ana branch push'larında şu kontroller çalışır:

```bash
dart run build_runner build --delete-conflicting-outputs
dart format --set-exit-if-changed lib test integration_test
flutter analyze
flutter test --coverage
flutter build apk --debug --flavor development -t lib/main_development.dart
flutter build web --release -t lib/main_production.dart
```

### İzinler ve Push Bildirimleri

Permission ve push notification katmanları `lib/core/permissions` ve
`lib/core/notifications` altında platform plugin'lerini feature kodundan izole
eder. Detaylı kullanım için `docs/permissions-and-notifications.md` dosyasına
bakın.

---

## 🧪 Test Stratejisi

Proje, "Sıfır Hata" politikası kapsamında kapsamlı test araçları sunar:

- **Unit & Widget Tests:** İş mantığı ve UI bileşenlerinin testi.
- **Integration Tests:** Uçtan uca kullanıcı senaryoları.
- **Fakes:** `test/test_helpers/fakes.dart` altında gerçek servisleri simüle eden güvenilir test yardımcıları.

---

## 📝 İsimlendirme Standartları (Riverpod 3.x)

| Alan           | Sağlayıcı örneği                            | Not                                       |
| :------------- | :------------------------------------------ | :---------------------------------------- |
| Startup / gate | `appStartupControllerProvider`              | Splash ve redirect akışını yönetir        |
| Onboarding     | `onboardingCompletionControllerProvider`    | İlk kullanım durumunu saklar              |
| Theme          | `themeModeControllerProvider`               | ThemeMode'u preferences ile senkron tutar |
| Locale         | `localeControllerProvider`                  | Locale seçimini ve kalıcılığı yönetir     |
| Notifications  | `notificationsPreferenceControllerProvider` | Basit app preference örneği               |

---

## 🏁 Canlıya Almadan Önce (Checklist)

1. **Application ID:** `android/app/build.gradle.kts` ve Xcode üzerinden bundle identifier'ı güncelleyin.
2. **Uygulama İsmi:** AndroidManifest, Info.plist ve web manifest dosyalarında uygulama adını ayarlayın.
3. **API URL:** Eğer bu template'e backend ekleyecekseniz `lib/core/config/app_config.dart` içindeki adresleri güncelleyin.
4. **Version Config URL:** Zorunlu güncelleme kullanacaksanız `lib/core/config/app_config.dart` içindeki `versionConfigUrl` alanını doldurun.
5. **REST / JWT Backend:** Backend (`TULPAR-BN` veya custom Node.js/Rust/Go/Python API) üzerindeki `/auth/*` ve Google/Apple OAuth doğrulama endpoint'lerini production domain'inizle yapılandırın.

---

## 🚀 CLI Kullanımı ve Sürümleme (Roadmap)

Bu şablon doğrudan klonlanabileceği gibi **`create-tulpar` CLI** üzerinden tekli proje veya full-stack kombinasyon (Backend + Web + Mobil) olarak da başlatılabilir:

```bash
npx create-tulpar my-app --template tulpar-mfb
```

- **Mevcut Durum:** CLI şu aşamada doğrudan `main` dalının en güncel halini çeker.
- **Planlanan Geliştirme (Tag Bazlı Sürümleme):** İleriki geliştirme aşamasında tüm `tulpar-*` repolarında Git tag/release bazlı sürümleme (`v1.0.0` vb.) devreye alınacak; CLI üzerinden belirli bir sürüm etiketine sabitleme desteği eklenecektir.

---

## 📄 Lisans

Bu proje [MIT Lisansı](LICENSE) altında lisanslanmıştır. Ticari veya kişisel tüm projelerinizde serbestçe kullanabilir, değiştirebilir ve dağıtabilirsiniz.

---

_Bu şablon, sürdürülebilir mobil uygulamalar geliştirmek için bir başlangıç değil, bir standarttır._
