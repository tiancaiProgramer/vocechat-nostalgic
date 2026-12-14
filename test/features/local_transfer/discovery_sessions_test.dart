import 'package:flutter_test/flutter_test.dart';
import 'package:vocechat_client/features/local_transfer/data/discovery_sessions.dart';

void main() {
  test('quick reopen replaces old TLS identity even when DNS-SD is late', () {
    final sessions = DiscoverySessions();
    final old = sessions.open('a');
    sessions.close(old);
    final fresh = sessions.open('a');
    expect(fresh, isNot(old));
    for (final reversed in [false, true]) {
      final lan = MapEntry('new-fp', (name: 'Device', stamp: fresh));
      final dns = MapEntry('old-fp', (name: 'Device', stamp: old));
      final entries = reversed ? [lan, dns] : [dns, lan];
      expect(visibleTransferDevices(Map.fromEntries(entries)),
          {'new-fp': 'Device'});
    }
  });

  test('same name phones, legacy and invalid records stay independent', () {
    final sessions = DiscoverySessions();
    final stamp = sessions.open('a');
    final next = sessions.open('b');
    final entries = <String, DiscoveryEntry>{
      'first': (name: 'phone', stamp: stamp),
      'second': (name: 'phone', stamp: DiscoverySessions().open('a')),
      'other-account': (name: 'phone', stamp: next),
      'legacy': (name: 'phone', stamp: null),
      'malformed': (name: 'phone', stamp: 'not:a:stamp'),
    };
    expect(visibleTransferDevices(entries).keys, entries.keys);
  });

  testWidgets('short-lived alias expires and a stale close cannot reset it',
      (tester) async {
    final sessions = DiscoverySessions();
    final old = sessions.open('a');
    final fresh = sessions.open('a');
    sessions.close(old);
    await tester.pump(const Duration(seconds: 101));
    final next = sessions.open('a');
    expect(next.split(':').first, fresh.split(':').first);
    sessions.close(next);
    await tester.pump(const Duration(seconds: 101));
    final after = sessions.open('a');
    expect(after.split(':').first, isNot(fresh.split(':').first));
  });
}
