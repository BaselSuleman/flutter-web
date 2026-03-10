import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'bloc_observer.dart';
import 'core/services/firebase_service.dart';
import 'firebase_options.dart';
import 'portfolio_app.dart';

void main() async {
  Bloc.observer = MyBlocObserver();
  runApp(const PortfolioApp());
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseService.instance.logWebsiteVisit();
  await dotenv.load(fileName: ".env");
}
