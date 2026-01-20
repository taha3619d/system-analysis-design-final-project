import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static late final SupabaseClient client;

  
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://dbwkkxosvwmzfgbancqg.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRid2treG9zdndtemZnYmFuY3FnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY2NTA1NjUsImV4cCI6MjA4MjIyNjU2NX0.J24qSmTT0iSuFyed25OgdSjXgb6750y5WHTsUbwNyRw',
    );
    client = Supabase.instance.client;
  }
}
