# Notification System Implementation Guide

Bu dokuman, bu Flutter template uzerindeki mevcut notification altyapisini gercek bir urun senaryosuna tasimak icin izlenecek adimlari anlatir. Kapsam uc parcadan olusur:

- Flutter client: izin, token, mesaj alma ve route etme.
- Backend: token kaydi, hedefleme, guvenli FCM gonderimi.
- Admin panel: segment secme, kampanya/duyuru hazirlama, gonderim ve takip.

> Onemli: FCM bildirimi mobil uygulamanin icinden dogrudan tum kullanicilara gonderilmemelidir. Gonderim islemi guvenilir bir ortamdan yapilmalidir: backend API, Firebase Cloud Functions veya baska bir server-side servis.

## 1. Mevcut Durum

Bu projede client tarafinda su parcalar hazir:

- `firebase_messaging` dependency olarak mevcut.
- `lib/core/notifications/push_notification_service.dart` FCM'i `PushNotificationService` arayuzu arkasina alir.
- `pushNotificationTokenProvider` FCM token okur.
- `pushNotificationTokenRefreshProvider` token degisimlerini stream olarak verir.
- `foregroundPushNotificationProvider` app acikken gelen mesajlari verir.
- `openedPushNotificationProvider` bildirime tiklanarak acilan mesajlari verir.
- `firebaseMessagingBackgroundHandler` background isolate icin kayitlidir.
- Firebase henuz configure edilmemisse servis `UnavailablePushNotificationService` ile no-op calisir.
- Settings ekranindaki bildirim switch'i `NotificationsPreferenceController` uzerinden izin ister ve preference saklar.

Eksik olan production parcalari:

- FCM token'i backend'e kaydeden client API.
- Token refresh oldugunda backend'i guncelleyen listener.
- Logout veya hesap silmede token kaydini pasife alma.
- Backend tarafinda token tablosu ve notification gonderim API'leri.
- Admin panelde bildirim olusturma, hedefleme, zamanlama ve sonuc takip ekranlari.
- Foreground'da sistem banner'i gostermek icin gerekirse `flutter_local_notifications`.
- Notification inbox isteniyorsa backend'de kalici notification tablosu.

## 2. Mimari Karar

Onerilen mimari:

```text
Admin Panel
   |
   | 1. Notification campaign olusturur
   v
Backend API
   |
   | 2. Kullanici/segment/topic hedeflerini cozer
   | 3. FCM Admin SDK veya HTTP v1 API ile gonderir
   v
Firebase Cloud Messaging
   |
   | 4. Android/iOS cihazlara iletir
   v
Flutter App
   |
   | 5. Foreground/background/opened mesajlari isler
```

Client sadece sunlari yapmali:

- Kullanici iznini almak.
- FCM token uretmek ve backend'e kaydetmek.
- Gelen mesaji UI veya route davranisina cevirmek.

Backend sunlari yapmali:

- Tokenlari kullanici, platform, cihaz ve environment ile iliskilendirmek.
- Gonderim yetkisini kontrol etmek.
- Firebase service account gibi gizli credential'lari saklamak.
- Mesaji FCM'e gondermek.
- Gonderim sonucunu loglamak.

Admin panel sunlari yapmali:

- Yetkili kullaniciya bildirim olusturma ekrani vermek.
- Hedef kitle secimini yaptirmak.
- Onizleme, test gonderimi ve canli gonderimi ayirmak.
- Gonderim durumunu gostermek.

## 3. Firebase Kurulumu

1. Firebase Console'da proje olustur.
2. Android app ekle.
   - Paket adini flavor'a gore dogru gir.
   - Ornek:
     - `com.your_company.your_app.dev`
     - `com.your_company.your_app.staging`
     - `com.your_company.your_app`
   - `google-services.json` indir.
3. iOS app ekle.
   - Bundle identifier'i flavor/scheme yapina gore dogru gir.
   - `GoogleService-Info.plist` indir.
4. FlutterFire CLI ile config uret.

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

5. iOS icin Apple Developer hesabinda APNs Auth Key olustur.
6. Firebase Console > Project Settings > Cloud Messaging altinda APNs key'i yukle.
7. Android 13+ icin `POST_NOTIFICATIONS` izni zaten manifest'te mevcut.
8. iOS'ta push notification capability ve background modes ayarlari Xcode projesinde kontrol edilmeli.

## 4. Client Tarafi Uygulama Adimlari

### 4.1 Token Kaydetme API'si Eklenmeli

Backend'de su sekilde bir endpoint olmasi onerilir:

```http
POST /api/v1/push-tokens
Authorization: Bearer USER_ACCESS_TOKEN
Content-Type: application/json
```

Body:

```json
{
  "token": "FCM_DEVICE_TOKEN",
  "platform": "ios",
  "appVersion": "1.1.0",
  "buildNumber": "2",
  "environment": "production",
  "deviceId": "optional-device-id",
  "locale": "tr-TR",
  "timezone": "Europe/Istanbul"
}
```

Backend cevabi:

```json
{
  "id": "push_token_record_id",
  "enabled": true
}
```

### 4.2 Client'ta Token Sync Servisi

Flutter tarafinda login sonrasi calisacak bir servis eklenmeli:

```dart
final token = await ref.read(pushNotificationTokenProvider.future);
if (token != null) {
  await ref.read(pushTokenApiProvider).register(token);
}
```

Bu islem su anlarda tetiklenmeli:

- Kullanici login oldugunda.
- Kullanici notification izni verdiginde.
- App acilisinda user authenticated ise.
- Token refresh oldugunda.

Token refresh dinleme ornegi:

```dart
ref.listen(pushNotificationTokenRefreshProvider, (previous, next) {
  next.whenData((token) {
    ref.read(pushTokenApiProvider).register(token);
  });
});
```

### 4.3 Logout'ta Token Pasife Alinmali

Logout sirasinda backend'e token silme veya pasife alma istegi atilmali:

```http
DELETE /api/v1/push-tokens/current
Authorization: Bearer USER_ACCESS_TOKEN
```

Alternatif:

```http
PATCH /api/v1/push-tokens/current
Content-Type: application/json

{
  "enabled": false
}
```

### 4.4 Notification Permission Akisi

Mevcut `NotificationsPreferenceController` switch acilirken `requestAuthorization()` cagiriyor.

Production davranisi icin eklenmesi gerekenler:

- Izin reddedildiyse kullaniciya ayarlar ekranina gitmesini soyleyen UI.
- `denied` ve `permanentlyDenied` benzeri platform durumlarini net gosteren copy.
- Izin verilirse token sync islemini tetikleme.
- Kullanici switch'i kapatirsa backend'deki token'i `enabled=false` yapma.

### 4.5 Gelen Mesaja Gore Route Etme

FCM payload icinde `data` alani zorunlu tutulmali. Ornek:

```json
{
  "type": "order_status",
  "orderId": "123",
  "deeplink": "/orders/123"
}
```

Client tarafinda:

- `openedPushNotificationProvider` dinlenir.
- `getInitialMessage()` app cold start ile bildirimden acildiginda kontrol edilir.
- `data.type` veya `data.deeplink` route'a cevrilir.

Ornek route karar tablosu:

| `data.type`      | Gidilecek ekran     |
| ---------------- | ------------------- |
| `order_status`   | Order detail        |
| `message`        | Chat detail         |
| `security_alert` | Security settings   |
| `announcement`   | Announcement detail |

### 4.6 Foreground Bildirim Davranisi

FCM foreground mesajlarini stream olarak verir. Uygulama acikken sistem notification banner'i her platformda otomatik beklenmemelidir.

Secenekler:

- App icinde snackbar/banner/modal gostermek.
- Notification inbox'a item eklemek.
- Sistem notification banner'i isteniyorsa `flutter_local_notifications` eklemek.

Oneri:

- Transactional kritik mesajlarda app ici banner kullan.
- Marketing/duyuru mesajlarinda app acikken sessiz inbox update yeterli olabilir.
- Native notification banner gerekiyorsa local notification katmani ekle.

## 5. Backend Tarafi

### 5.1 Veri Modeli

Minimum tablo: `push_tokens`

```text
push_tokens
- id
- user_id
- token
- platform              ios | android | web
- environment           development | staging | production
- app_version
- build_number
- locale
- timezone
- enabled
- last_seen_at
- created_at
- updated_at
- revoked_at
```

Unique index onerisi:

```text
unique(token, environment)
```

Kullanici ayni anda birden fazla cihaza sahip olabilir. Bu nedenle `user_id` unique olmamali.

Notification log icin tablo:

```text
notification_campaigns
- id
- title
- body
- data_json
- target_type           user | segment | topic | all
- target_query_json
- status                draft | scheduled | sending | sent | failed | cancelled
- scheduled_at
- created_by
- created_at
- updated_at
```

Gonderim sonucu icin:

```text
notification_deliveries
- id
- campaign_id
- user_id
- push_token_id
- fcm_message_id
- status                pending | sent | failed
- error_code
- error_message
- sent_at
- created_at
```

### 5.2 Backend API'leri

Client API:

```http
POST /api/v1/push-tokens
DELETE /api/v1/push-tokens/current
PATCH /api/v1/push-preferences
```

Admin API:

```http
POST /api/admin/notifications/campaigns
GET /api/admin/notifications/campaigns
GET /api/admin/notifications/campaigns/:id
POST /api/admin/notifications/campaigns/:id/test
POST /api/admin/notifications/campaigns/:id/send
POST /api/admin/notifications/campaigns/:id/cancel
GET /api/admin/notifications/campaigns/:id/deliveries
```

### 5.3 FCM Admin SDK ile Gonderim

Node.js backend ornegi:

```js
import admin from 'firebase-admin';

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
});

export async function sendPushToToken(token, payload) {
  return admin.messaging().send({
    token,
    notification: {
      title: payload.title,
      body: payload.body,
    },
    data: {
      type: payload.type,
      entityId: payload.entityId,
      deeplink: payload.deeplink,
    },
    android: {
      priority: 'high',
    },
    apns: {
      payload: {
        aps: {
          sound: 'default',
        },
      },
    },
  });
}
```

Birden fazla token'a gonderim:

```js
await admin.messaging().sendEachForMulticast({
  tokens,
  notification: {
    title: 'Yeni duyuru',
    body: 'Detaylari gormek icin dokun.',
  },
  data: {
    type: 'announcement',
    announcementId: 'ann_123',
  },
});
```

### 5.4 FCM HTTP v1 ile Gonderim

Endpoint:

```text
POST https://fcm.googleapis.com/v1/projects/PROJECT_ID/messages:send
```

Payload:

```json
{
  "message": {
    "token": "FCM_DEVICE_TOKEN",
    "notification": {
      "title": "Yeni bildirim",
      "body": "Bildirim detayi"
    },
    "data": {
      "type": "announcement",
      "announcementId": "ann_123",
      "deeplink": "/announcements/ann_123"
    },
    "android": {
      "priority": "HIGH"
    },
    "apns": {
      "payload": {
        "aps": {
          "sound": "default"
        }
      }
    }
  }
}
```

HTTP v1 API, OAuth 2 access token ister. Bu nedenle service account bilgisi client'a konulmaz; sadece backend tarafinda tutulur.

## 6. Admin Panel

Admin panel bu surecin operator arayuzudur. Flutter client bildirim alir; admin panel bildirimi olusturur ve backend'e gonderim emri verir.

### 6.1 Ekranlar

Minimum ekranlar:

1. Notification Campaign List
   - Draft, scheduled, sent, failed durumlari.
   - Tarih, creator, hedef tipi, gonderim sayisi.
2. Campaign Create/Edit
   - Title
   - Body
   - Image URL opsiyonel
   - Data payload editor
   - Target type
   - Schedule time
3. Target Builder
   - Tum kullanicilar
   - Tek kullanici
   - Segment
   - Topic
   - CSV user id listesi
4. Preview
   - Android preview
   - iOS preview
   - Data payload preview
5. Test Send
   - Admin'in kendi cihazina test gonderimi.
   - Belirli test user id veya test token.
6. Delivery Report
   - Sent count
   - Failed count
   - Invalid token count
   - Error code listesi

### 6.2 Admin Panel Form Alanlari

```text
title: required, max 80 chars
body: required, max 180 chars
targetType: all | segment | users | topic
deeplink: optional
data.type: required
data.entityId: optional
scheduledAt: optional
priority: normal | high
dryRun: boolean
```

### 6.3 Admin Panel Akisi

1. Admin "Create notification" tiklar.
2. Baslik ve govde girer.
3. Hedef kitle secer.
4. `data.type` ve varsa entity id girer.
5. Preview ekraninda kontrol eder.
6. Once "Send test" ile kendi cihazina gonderir.
7. Test basariliysa "Schedule" veya "Send now" yapar.
8. Backend campaign'i `sending` durumuna alir.
9. Backend tokenlari cozer ve FCM'e gonderir.
10. Her token icin delivery sonucu kaydedilir.
11. Admin panel raporu gosterir.

### 6.4 Guvenlik

- Admin panelde bildirim gonderme yetkisi ayrica role/permission ile korunmali.
- Service account credential admin panel frontend'ine asla verilmemeli.
- Admin panel sadece backend API'ye istek atmali.
- Backend audit log tutmali:
  - Kim gonderdi?
  - Ne zaman gonderdi?
  - Kime gonderdi?
  - Payload neydi?
- Production'a toplu bildirim icin iki asamali onay dusunulebilir.
- Rate limit olmali.
- Test gonderimi ile production gonderimi ayrilmali.

## 7. Topic Kullanimi

Topic, kullanici segmentleri icin pratik olabilir:

```dart
await ref
    .read(pushNotificationServiceProvider)
    .subscribeToTopic('announcements_tr');
```

Kullanici topic'ten cikarilacaksa:

```dart
await ref
    .read(pushNotificationServiceProvider)
    .unsubscribeFromTopic('announcements_tr');
```

Topic onerileri:

```text
announcements_all
announcements_tr
announcements_en
product_updates
security_alerts
```

Dikkat:

- Hassas veya kullaniciya ozel bildirimlerde topic kullanma.
- Siparis, mesaj, hesap guvenligi gibi kisiye ozel bildirimlerde token/user hedefleme kullan.
- Topic aboneligini backend karar versin; client rastgele topic'e abone olmamali.

## 8. Payload Standardi

Tum bildirimlerde ortak bir data semasi kullan:

```json
{
  "type": "announcement",
  "entityId": "ann_123",
  "deeplink": "/announcements/ann_123",
  "campaignId": "cmp_123",
  "priority": "normal"
}
```

Onerilen `type` degerleri:

```text
announcement
message
order_status
security_alert
account_update
marketing
```

Client bilinmeyen `type` gelirse guvenli fallback yapmali:

- App home ekranina git.
- Notification inbox varsa ilgili item'i ac.
- Hata firlatma.

## 9. Test Plani

### 9.1 Client Testleri

- Firebase configure degilken app aciliyor mu?
- Notification switch izin istiyor mu?
- Izin reddedilince switch false kaliyor mu?
- Token null donerse app hata vermiyor mu?
- Token refresh backend'e tekrar yaziliyor mu?
- Foreground mesaj app ici UI'ya dusuyor mu?
- Notification'a tiklayinca dogru route aciliyor mu?
- Cold start ile initial message dogru isleniyor mu?

### 9.2 Backend Testleri

- Token kaydi idempotent mi?
- Ayni token tekrar gelirse duplicate olusmuyor mu?
- Logout token'i pasife aliyor mu?
- Invalid token FCM'den hata donerse token pasife aliniyor mu?
- Segment query dogru tokenlari seciyor mu?
- Admin yetkisi olmayan kullanici gonderim yapamiyor mu?

### 9.3 Admin Panel Testleri

- Draft olusturma.
- Preview.
- Test gonderimi.
- Schedule.
- Cancel.
- Send now.
- Delivery report.
- Yetkisiz kullanici bloklanmasi.

## 10. Bu Repoda Yapilacak Somut Isler

Client tarafinda:

1. `PushTokenApi` abstraction ekle.
2. `DioPushTokenApi` implementasyonu ekle.
3. Login sonrasi token sync tetikle.
4. Token refresh listener ekle.
5. Logout akisini token revoke ile genislet.
6. `getInitialMessage()` icin app startup listener ekle.
7. `openedPushNotificationProvider` icin route listener ekle.
8. Foreground mesaj icin app ici banner veya local notification karari ver.

Backend tarafinda:

1. `push_tokens` tablosu ekle.
2. Client token register endpoint'i ekle.
3. Token revoke endpoint'i ekle.
4. Admin campaign endpoint'leri ekle.
5. Firebase Admin SDK kur.
6. Gonderim job/queue sistemi ekle.
7. Delivery log ekle.

Admin panel tarafinda:

1. Campaign list ekranini ekle.
2. Create/edit formunu ekle.
3. Target builder ekle.
4. Preview ve test send ekle.
5. Delivery report ekle.
6. Role based access control uygula.

## 11. Kaynaklar

- Firebase Flutter FCM setup: https://firebase.google.com/docs/cloud-messaging/flutter/get-started
- Firebase Flutter receive messages: https://firebase.google.com/docs/cloud-messaging/flutter/receive-messages
- Firebase HTTP v1 send API: https://firebase.google.com/docs/cloud-messaging/send/v1-api
- Firebase Admin SDK send messages: https://firebase.google.com/docs/cloud-messaging/send-message
- FlutterFire messaging notifications: https://firebase.flutter.dev/docs/messaging/notifications/
