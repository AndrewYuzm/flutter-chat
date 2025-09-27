// Run this script to update the API key once you get it from Supabase dashboard
// Usage: dart update_api_key.dart YOUR_NEW_API_KEY

import 'dart:io';

void main(List<String> args) async {
  if (args.isEmpty) {
    print('Usage: dart update_api_key.dart YOUR_NEW_API_KEY');
    print('Get your key from: https://supabase.com/dashboard/project/gefenhjgnjpqeymresxk/settings/api');
    return;
  }

  final newKey = args[0];
  final file = File('lib/utils/environment.dart');

  if (!await file.exists()) {
    print('Error: environment.dart file not found');
    return;
  }

  String content = await file.readAsString();

  // Replace the API key
  final oldKeyPattern = r"const supabaseAnonKey = String\.fromEnvironment\('SUPABASE_KEY', defaultValue: '[^']+'\);";
  final newKeyString = "const supabaseAnonKey = String.fromEnvironment('SUPABASE_KEY', defaultValue: '$newKey');";

  content = content.replaceAll(
    RegExp(r"const supabaseAnonKey = String\.fromEnvironment\('SUPABASE_KEY', defaultValue: '[^']+'\);"),
    newKeyString
  );

  await file.writeAsString(content);
  print('✅ API key updated successfully!');
  print('New key: ${newKey.substring(0, 20)}...');
  print('');
  print('Now run the app with:');
  print('  flutter run -d RFCT81GGQ1A');
}