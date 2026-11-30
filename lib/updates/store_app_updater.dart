import 'dart:convert';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import 'app_updater.dart';
import 'play_app_updater.dart' show packageVersion;

/// Asks the App Store for the latest version and sends the user there to
/// install it. iOS has no in-app update API, so the store does the work.
class StoreAppUpdater implements AppUpdater {
  StoreAppUpdater({
    this.bundleId = 'com.rishabhchauhan.neon',
    http.Client? client,
    Future<String?> Function()? version,
    Future<bool> Function(Uri url)? openUrl,
    String? Function()? country,
    DateTime Function()? now,
  }) : _client = client ?? http.Client(),
       _version = version ?? packageVersion,
       _open = openUrl ?? _openExternally,
       _country = country ?? _deviceCountry,
       _now = now ?? DateTime.now;

  final String bundleId;
  final http.Client _client;
  final Future<String?> Function() _version;
  final Future<bool> Function(Uri) _open;
  final String? Function() _country;
  final DateTime Function() _now;

  Uri? _storeUrl;

  static Future<bool> _openExternally(Uri url) =>
      launchUrl(url, mode: LaunchMode.externalApplication);

  static String? _deviceCountry() =>
      PlatformDispatcher.instance.locale.countryCode;

  @override
  bool get supported => true;

  @override
  Future<String?> currentVersion() => _version();

  /// The lookup for this app in the user's own store country. Apps can be
  /// listed in some countries only, and each country has its own catalog.
  Uri lookupUrl() => Uri.https('itunes.apple.com', '/lookup', {
    'bundleId': bundleId,
    if (_country() case final c? when c.isNotEmpty) 'country': c.toLowerCase(),
    // The lookup is cached at the edge; a changing value skips stale copies.
    '_': '${_now().millisecondsSinceEpoch ~/ 3600000}',
  });

  @override
  Future<AvailableUpdate?> check() async {
    final installed = (await _version())?.split(' ').first;
    if (installed == null) return null;
    try {
      final response = await _client
          .get(lookupUrl())
          .timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) return null;
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final results = body['results'] as List? ?? const [];
      if (results.isEmpty) return null;
      final app = results.first as Map<String, dynamic>;
      final latest = app['version'] as String?;
      if (latest == null || compareVersions(latest, installed) <= 0) {
        return null;
      }
      _storeUrl = Uri.tryParse(app['trackViewUrl'] as String? ?? '');
      return AvailableUpdate(id: latest, version: latest);
    } on Object catch (e) {
      debugPrint('App Store update check failed: $e');
      return null;
    }
  }

  @override
  Future<UpdateOutcome> start(AvailableUpdate update) async {
    final url = _storeUrl;
    if (url == null) return UpdateOutcome.failed;
    try {
      return await _open(url) ? UpdateOutcome.started : UpdateOutcome.failed;
    } on Object catch (e) {
      debugPrint('Could not open the App Store: $e');
      return UpdateOutcome.failed;
    }
  }

  /// The App Store installs it; nothing to finish here.
  @override
  Future<void> install() async {}
}
