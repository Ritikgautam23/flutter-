import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://odcfynkjlbjmklensarv.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9kY2Z5bmtqbGJqbWtsZW5zYXJ2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxNDEwNjMsImV4cCI6MjA4MTcxNzA2M30.BtIMaCDZOhuCgmBEF2YY_3NOtvb-EcX2hL_YJc3F4V8';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}