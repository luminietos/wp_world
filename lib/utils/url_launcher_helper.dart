import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:wp_world/l10n/app_localizations.dart';

class UrlLauncherHelper {
  static Future<void> openExternalUrl({
    required BuildContext context,
    required String url,
    required String label,
  }) async {
    try {
      final uri = Uri.parse(url);
      final localizations = AppLocalizations.of(context)!;

      final success = await launchUrl(uri, webOnlyWindowName: '_blank');

      if (!success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizations.unableToOpenLink(label))),
        );
      }
    } catch (_) {
      if (context.mounted) {
        final localizations = AppLocalizations.of(context)!;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizations.errorOpeningLink(label))),
        );
      }
    }
  }
}
