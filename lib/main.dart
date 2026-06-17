import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'bloc_observer.dart';
import 'core/services/firebase_service.dart';
import 'firebase_options.dart';
import 'portfolio_app.dart';

void main() async {
  // 1. Ensure bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();

  try {
    // 2. Load environment variables (used by the contact form's SMTP creds).
    //    Optional: a missing/empty .env must never crash startup — the contact
    //    form degrades gracefully without credentials.
    try {
      await dotenv.load(fileName: ".env");
    } catch (e) {
      print("Optional .env not loaded (contact form will be disabled): $e");
    }

    // 3. Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // 4. Log visit (wrapped in a try-catch so it doesn't crash the app if it fails)
    try {
      FirebaseService.instance.logWebsiteVisit();
    } catch (e) {
      print("Warning: Failed to log website visit: $e");
    }

    // 5. Run the actual app
    runApp(const PortfolioApp());

  } catch (e, stacktrace) {
    // 6. If anything above completely fails, catch it and show it!
    print("=== CRITICAL INITIALIZATION ERROR ===");
    print(e.toString());
    print(stacktrace.toString());

    // Run a basic error screen so the app doesn't just stay blank
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Initialization Error:\n$e",
              style: const TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ));
  }
}