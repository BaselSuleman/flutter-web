import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart';
import 'package:uuid/uuid.dart';

class FirebaseService {
  FirebaseService._();
  static final FirebaseService instance = FirebaseService._();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Log when a user visits the website, along with rich profile data!
 Future<void> logWebsiteVisit({String? email}) async {
    try {
      // 1. Log to Firebase Analytics
      try {
        await _analytics.logEvent(
          name: 'website_visit',
          parameters: email != null ? {'user_email': email} : null,
        );
        await _analytics.logAppOpen();
      } catch (e) {
        print('Analytics blocked or failed: $e');
      }

      // 2. Build a rich visitor profile
      String? city, country, isp, ip;
      try {
        // SWAPPED API: Using ipapi.co which supports CORS on the free tier
        final response = await http.get(Uri.parse('https://ipapi.co/json/'));
        
        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          // Updated parsing to match the new API response
          city = data['city'];
          country = data['country_name']; // Note: ipapi uses 'country_name'
          isp = data['org'];              // Note: ipapi uses 'org' for ISP
          ip = data['ip'];
        } else {
          print('IP API failed with status: ${response.statusCode}');
        }
      } catch (e) {
        print("Could not fetch IP data: $e");
      }

      // 3. Track returning users via Local Storage (if on web)
      String visitorId = 'unknown';
      bool isReturning = false;
      
      try {
        if (kIsWeb) {
          visitorId = window.localStorage['portfolio_visitor_id'] ?? '';
          if (visitorId.isEmpty) {
            visitorId = const Uuid().v4(); // Generate new unique ID
            window.localStorage['portfolio_visitor_id'] = visitorId;
          } else {
            isReturning = true;
          }
        }
      } catch (e) {
        print("Local storage not available: $e");
      }

      // 4. Store explicitly in Firestore with all the rich data!
      await _firestore.collection('website_visits').add({
        'email': email ?? 'anonymous',
        'visitorId': visitorId,
        'isReturningVisitor': isReturning,
        'location': {
          'city': city ?? 'Unknown',
          'country': country ?? 'Unknown',
          'isp': isp ?? 'Unknown',
          'ip': ip ?? 'Hidden'
        },
        'userAgent': kIsWeb ? window.navigator.userAgent : 'Mobile App',
        'visitedAt': FieldValue.serverTimestamp(),
        'platform': 'web',
      });
      print('Rich Visit Profile logged to Firebase successfully.');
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
