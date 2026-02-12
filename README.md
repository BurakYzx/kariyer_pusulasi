# Kariyer Pusulası (Flutter)

Kariyer Pusulası için modern, minimal ve genişletilebilir Flutter mobil uygulama iskeleti.

## Özellikler
- Google ile giriş (Supabase Auth)
- Supabase `profiles` tablosundan kullanıcı ad/soyad bilgisini çekme
- Giriş sonrası ana sayfada kullanıcı bilgisini gösterme
- Chat / Yol Haritası / Ana Sayfa / Profil sekmeli app shell
- Dark / Light / Sistem tema geçişi
- AI entegrasyonuna hazır katmanlar (`ChatMessage`, `MessageService`)

## Kurulum
1. Flutter kurun.
2. Bu depoyu klonlayın.
3. `lib/core/config/supabase_config.dart` dosyasında aşağıdaki alanları doldurun:
   - `url`
   - `anonKey`
   - `redirectUrl`
4. Supabase panelinde Google provider'ı aktif edin.
5. `profiles` tablosunda aşağıdaki alanların olduğundan emin olun:
   - `id` (auth user id ile eşleşen)
   - `email`
   - `first_name`
   - `last_name`
6. Paketleri yükleyin:
   ```bash
   flutter pub get
   ```
7. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

## Notlar
- Şu an gerçek AI çağrısı yok; yalnızca UI ve mimari altyapı hazır.
- Supabase veritabanı işlemlerini kolayca genişletebilmeniz için servis katmanları ayrılmıştır.
