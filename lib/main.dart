import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:gamepedia/app/app.dart';

void main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    debugPrint("🚀 Gamepedia Starting...");
    
    // Load Environment Variables
    try {
      debugPrint("📂 Loading .env file...");
      await dotenv.load(fileName: ".env");
      debugPrint("✅ .env loaded successfully");
    } catch (e) {
      debugPrint("❌ Failed to load .env: $e");
    }

    runApp(const ProviderScope(child: GamepediaApp()));
  }, (error, stack) {
    debugPrint("☠️ Uncaught Error: $error");
    debugPrint(stack.toString());
  });
}
