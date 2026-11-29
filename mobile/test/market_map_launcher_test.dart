import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:south_omo_market/maps/market_map_launcher.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('south_omo_market/maps');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('opens an OpenStreetMap URL for validated coordinates', () async {
    String? openedUrl;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'openUrl');
      openedUrl = (call.arguments as Map)['url'] as String;
      return true;
    });

    expect(await MarketMapLauncher.open(latitude: 5.6, longitude: 36.5), isTrue);
    final uri = Uri.parse(openedUrl!);
    expect(uri.host, 'www.openstreetmap.org');
    expect(uri.queryParameters['mlat'], '5.6');
    expect(uri.queryParameters['mlon'], '36.5');
    expect(uri.queryParameters['zoom'], '16');
  });

  test('rejects out-of-range coordinates without opening an external map', () async {
    var called = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      called = true;
      return true;
    });

    expect(await MarketMapLauncher.open(latitude: 95, longitude: 36.5), isFalse);
    expect(called, isFalse);
  });
}
