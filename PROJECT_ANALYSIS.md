# Project Analysis: Flutter Production Template

Bu rapor, Flutter Production Template projesinin domain-bağımsız mimarisini, servis bağlantılarını ve tasarım sistemini özetler.

## 1. Teknik İskelet

Bu proje, yeni bir Flutter uygulamasını hızlıca başlatmak için düzenlenmiş bir iskelet sunar:

- **Framework:** Flutter 3.x ve Dart.
- **State Management:** `flutter_riverpod` ile reaktif ve test edilebilir state akışı.
- **Navigation:** `go_router` + typed routes ile güvenli yönlendirme.
- **Network:** `dio` ile interceptor tabanlı HTTP katmanı.
- **Persistence:** `shared_preferences` ile theme, locale ve onboarding gibi küçük app state'leri.
- **Observability:** Merkezi logging ve no-op error reporting arayüzü.
- **UI System:** Token tabanlı theme, spacing, layout ve ortak widget seti.

## 2. Mimari Yön

Proje bilinçli olarak domain-agnostic tutulur:

- `lib/bootstrap/` başlangıç sürecini toplar.
- `lib/app/` router, shell ve kök uygulama wrapper'ını yönetir.
- `lib/core/` tekrar kullanılabilir uygulama altyapılarını barındırır.
- `lib/features/` domain bağımlı değil, örnek akışlar ve reusable ekranlar için kullanılır.
- `lib/shared/` tüm uygulamada geçerli olan yardımcı layout bileşenlerini tutar.

Bu yaklaşım, template'i gerçek bir ürüne dönüştürürken domain kararlarını sonradan eklemeyi kolaylaştırır.

## 3. Servis Haritası

- **Bootstrap:** AppConfig, SharedPreferences, logger ve error reporter tek noktadan başlatılır.
- **Startup Flow:** Splash -> onboarding completion -> shell routing.
- **Preferences:** Theme, locale, notifications ve local reset akışı preferences üzerinden yürür.
- **Localization:** Locale seçimi reusable sheet ile yönetilir.
- **Bottom Sheet:** Overlay davranışı tek bir service üzerinden merkezileştirilir.
- **Network:** Auth token desteği açık, ancak template'te ürün-özel refresh mantığı yoktur.

## 4. Tasarım Sistemi

- Tema, renk, spacing ve layout token'ları merkezi `ThemeExtension` yapısında toplanır.
- Primitive, compound, navigation, feedback ve form bileşenleri aynı token setini kullanır.
- Explorer modülü, tasarım sistemini canlı bir katalog gibi doğrular.

## 5. Geliştirme Notları

- Domain-specific servis veya repository katmanları eklemeden önce, ihtiyacın gerçekten app-agnostic bir yapı mı yoksa ürün mantığı mı olduğunu ayırın.
- Yeni bir özellik eklenecekse önce core token'ları ve ortak widget'ları yeniden kullan, sonra feature ekranını kur.
- Görsel regresyonlar için golden test eklemek mantıklı bir sonraki adımdır.
