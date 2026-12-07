import 'dart:io';
import 'lan_transfer.dart';

/// Acknowledged files leave the queue; failed/cancelled files remain retryable.
class OutgoingTransferQueue {
  final files = <File>[];

  static const directThresholdBytes = 32 * 1024 * 1024;

  Future<LanPeer?> choosePeer({
    required LanPeer? Function() findLan,
    required Future<LanPeer?> Function()? connectDirect,
  }) async {
    if (connectDirect == null) return findLan();
    if (findLan() != null) {
      var bytes = 0;
      for (final file in files) {
        bytes += await file.length();
        if (bytes >= directThresholdBytes) break;
      }
      if (bytes < directThresholdBytes) {
        final lan = findLan();
        if (lan != null) return lan;
      }
    }
    return await connectDirect() ?? findLan();
  }

  Future<void> send(LanTransferEngine engine, LanPeer peer) async {
    if (engine.busy || files.isEmpty) return;
    final batch = List<File>.of(files);
    await engine.sendFiles(peer, batch);
    final delivered = engine.completedOutgoingPaths.intersection(
      batch.map((file) => file.path).toSet(),
    );
    files.removeWhere((file) => delivered.contains(file.path));
  }
}
