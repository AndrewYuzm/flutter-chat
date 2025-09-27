import 'dart:convert';
import 'dart:io';

void main() async {
  final url = 'https://gefenhjgnjpqeymresxk.supabase.co/rest/v1/';
  final key = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdlZmVuaGpnbnBqcWV5bXJlc3hrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MjczMjQ4NTAsImV4cCI6MjA0MjkwMDg1MH0.8bJ3Yz5dX7z6J2v7W9g8h7n6m5p4q3r2w1e9c6b4a2';

  print('Testing API connection...');
  print('URL: $url');
  print('Key: ${key.substring(0, 20)}...');

  try {
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse('${url}profiles?select=count'));
    request.headers.set('apikey', key);
    request.headers.set('Authorization', 'Bearer $key');

    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();

    print('Status: ${response.statusCode}');
    print('Response: $body');

    if (response.statusCode == 200) {
      print('✅ API key is valid');
    } else {
      print('❌ API key is invalid');
    }

  } catch (e) {
    print('❌ Error: $e');
  }
}