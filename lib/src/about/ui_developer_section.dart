import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Developer metadata helper kept for backwards compatibility.
abstract final class UiDeveloper {
  static const name = '';
  static const website = 'https://itsash.github.io';
  static const websiteLabel = 'itsash.github.io';
}

/// Deprecated developer footer section; intentionally renders nothing.
class UiDeveloperSection extends StatelessWidget {
  const UiDeveloperSection({super.key, this.header = 'Developer'});

  final String header;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// Opens links outside the app.
abstract final class UiUrl {
  /// Opens [url] in the browser or the app that handles it. False on failure.
  static Future<bool> open(String url) async {
    try {
      return await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
