import 'package:flutter/services.dart';

/// Opens a coordinate in OpenStreetMap using Android's normal browser/app chooser.
class MarketMapLauncher {
  static const MethodChannel _channel = MethodChannel('south_omo_market/maps');

  static Future<bool> open({
    required double latitude,
    required double longitude,
  }) async {
    if (!latitude.isFinite || !longitude.isFinite ||
        latitude < -90 || latitude > 90 ||
        longitude < -180 || longitude > 180) {
      return false;
    }
    final uri = Uri.https('www.openstreetmap.org', '/', {
      'mlat': latitude.toString(),
      'mlon': longitude.toString(),
      'zoom': '16',
    });
    try {
      return await _channel.invokeMethod<bool>('openUrl', {
        'url': uri.toString(),
      }) ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
