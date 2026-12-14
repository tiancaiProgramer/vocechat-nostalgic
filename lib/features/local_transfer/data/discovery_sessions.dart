import 'dart:async';
import 'dart:math';

/// A short-lived hint for merging two discovery transports. It never selects
/// a TLS identity, authenticates a peer, or survives an application restart.
class DiscoverySessions {
  String? _scope;
  String? _token;
  int _generation = 0;
  Timer? _expiry;

  String open(String scope) {
    _expiry?.cancel();
    if (_scope != scope || _token == null) {
      final random = Random.secure();
      _token = List.generate(
              16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'))
          .join();
      _scope = scope;
      _generation = 0;
    }
    return '$_token:${++_generation}';
  }

  void close(String? stamp) {
    if (_token == null || stamp != '$_token:$_generation') return;
    _expiry?.cancel();
    // Outlive the 90-second Android DNS-SD cache, then forget this alias.
    _expiry = Timer(const Duration(seconds: 100), () {
      _token = null;
      _scope = null;
    });
  }
}

typedef DiscoveryEntry = ({String name, String? stamp});

/// A late packet from the previous screen must not win over a newer session.
/// Keep different phones with the same model name and unstamped legacy peers.
Map<String, String> visibleTransferDevices(
    Map<String, DiscoveryEntry> entries) {
  final pattern = RegExp(r'^[a-f0-9]{32}:[1-9][0-9]{0,8}$');
  final latest = <String, int>{};
  final revisions = <String, (String, int)>{};
  for (final entry in entries.entries) {
    final stamp = entry.value.stamp;
    if (stamp == null || !pattern.hasMatch(stamp)) {
      continue;
    }
    final token = stamp.substring(0, 32);
    final revision = int.parse(stamp.substring(33));
    latest[token] = max(latest[token] ?? 0, revision);
    revisions[entry.key] = (token, revision);
  }
  final devices = <String, String>{};
  for (final entry in entries.entries) {
    final revision = revisions[entry.key];
    if (revision == null || revision.$2 == latest[revision.$1]) {
      devices[entry.key] = entry.value.name;
    }
  }
  return devices;
}
