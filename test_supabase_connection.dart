import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://gefenhjgnjpqeymresxk.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdlZmVuaGpnbnBqcWV5bXJlc3hrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MjczMjQ4NTAsImV4cCI6MjA0MjkwMDg1MH0.8bJ3Yz5dX7z6J2v7W9g8h7n6m5p4q3r2w1e9c6b4a2',
  );

  final supabase = Supabase.instance.client;

  print('Testing Supabase connection...');

  try {
    // Test basic connection
    final response = await supabase.from('profiles').select('count').execute();
    print('✅ Connection successful!');
    print('Profiles count: ${response.count}');

    // Test messages table
    final messagesResponse = await supabase.from('messages').select('count').execute();
    print('✅ Messages table accessible!');
    print('Messages count: ${messagesResponse.count}');

    // Test realtime subscription
    final subscription = supabase.from('messages').on(SupabaseEventTypes.all, (payload) {
      print('🔄 Realtime event received: ${payload.eventType}');
    }).subscribe();

    print('✅ Realtime subscription created!');

    // Wait a moment then cleanup
    await Future.delayed(Duration(seconds: 2));
    subscription.unsubscribe();

    print('✅ All tests completed successfully!');

  } catch (e) {
    print('❌ Error: $e');
    print('Database may not be properly set up.');
  }
}