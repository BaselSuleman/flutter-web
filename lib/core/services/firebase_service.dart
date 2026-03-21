import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class FirebaseService {
  FirebaseService._();
  static final FirebaseService instance = FirebaseService._();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Log when a user visits the website
  Future<void> logWebsiteVisit({String? email}) async {
    try {
      // Log to Firebase Analytics (great for aggregate data)
      try {
        await _analytics.logEvent(
          name: 'website_visit',
          parameters: email != null ? {'user_email': email} : null,
        );
        await _analytics.logAppOpen();
      } catch (e) {
        print('Analytics blocked or failed: $e');
      }

      // Store explicitly in Firestore (great if you want to see exactly how many row entries)
      await _firestore.collection('website_visits').add({
        'email': email ?? 'anonymous',
        'visitedAt': FieldValue.serverTimestamp(),
        'platform': 'web',
      });
      print('Visit logged to Firebase successfully.');
    } catch (e) {
      print('Failed to log visit to Firebase: $e');
    }
  }

  /// Log when a user clicks a specific link (your line)
  Future<void> logLinkClick(String linkName, String url) async {
    try {
      // Log to Firebase Analytics
      await _analytics.logEvent(
        name: 'link_clicked',
        parameters: {
          'link_name': linkName,
          'url': url,
        },
      );

      // (Optional) Store explicitly in Firestore
      await _firestore.collection('link_clicks').add({
        'linkName': linkName,
        'url': url,
        'clickedAt': FieldValue.serverTimestamp(),
      });
      print('Link click ($linkName) logged to Firebase.');
    } catch (e) {
      print('Failed to log link click to Firebase: $e');
    }
  }
}
