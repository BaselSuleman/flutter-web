import 'package:universal_html/html.dart' as html;

import '../services/firebase_service.dart';

/// Opens outbound links and records the click, so call sites don't repeat the
/// analytics + window.open pair.
abstract class LinkOpener {
  static void open(String name, String url, {bool sameTab = false}) {
    FirebaseService.instance.logLinkClick(name, url);
    html.window.open(url, sameTab ? '_self' : '_blank');
  }
}
