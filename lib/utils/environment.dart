import 'package:flutter/foundation.dart';

const supabaseUrl = 'https://gefenhjgnjpqeymresxk.supabase.co';
const supabaseAnonKey = String.fromEnvironment('SUPABASE_KEY', defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdlZmVuaGpnbmpwcWV5bXJlc3hrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg4NjE0OTEsImV4cCI6MjA3NDQzNzQ5MX0.ZNBdYkODTaRZnPOw2b63TBCz1XaOaxeGc6os9nZ9bZc');

void validateSupabaseConfig() {
  if (kDebugMode) {
    print('Supabase URL: $supabaseUrl');
    print('Supabase Anon Key: ${supabaseAnonKey.substring(0, 20)}...');
  }

  if (supabaseUrl == 'https://your-project.supabase.co' ||
      supabaseAnonKey == 'your-anon-key-here') {
    throw Exception(
      'Please configure your Supabase credentials.\n'
      '1. Go to https://supabase.com/dashboard/project/gefenhjgnjpqeymresxk/settings/api\n'
      '2. Copy the URL and anon key\n'
      '3. Update the values in lib/utils/environment.dart\n'
      'Or run with: flutter run --dart-define=SUPABASE_URL=your_url --dart-define=SUPABASE_KEY=your_key',
    );
  }
}
