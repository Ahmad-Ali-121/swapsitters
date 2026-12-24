/// Settings that change per environment (dev, staging, production).
///
/// The values are handed in when the app is started:
///   flutter run -d chrome --dart-define-from-file=env/dev.json
class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
}
