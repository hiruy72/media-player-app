import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path/path.dart' as p;
import 'package:sona_player/core/providers/isar_provider.dart';
import 'package:sona_player/core/constants/app_constants.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/media_kind.dart';

class MediaScannerService {
  MediaScannerService(this._isar);

  final Isar _isar;

  /// Scans common public directories (Android) and app cache. Extend with SAF / all files if needed.
  Future<int> scanCommonRoots({void Function(String status)? onStatus}) async {
    if (kIsWeb) return 0;
    final roots = <Directory>[];

    if (Platform.isAndroid) {
      final ext = Directory('/storage/emulated/0');
      if (ext.existsSync()) {
        roots.add(ext);
        for (final name in ['Download', 'Movies', 'Music', 'DCIM', 'Pictures', 'Documents']) {
          final sub = Directory(p.join(ext.path, name));
          if (sub.existsSync()) roots.add(sub);
        }
      }
    } else if (Platform.isWindows) {
      final user = Platform.environment['USERPROFILE'];
      if (user != null) {
        for (final name in ['Videos', 'Music', 'Downloads', 'Desktop']) {
          final sub = Directory(p.join(user, name));
          if (sub.existsSync()) roots.add(sub);
        }
      }
    } else {
      try {
        roots.add(Directory(Platform.environment['HOME'] ?? '.'));
      } catch (_) {}
    }

    var count = 0;
    for (final root in roots) {
      onStatus?.call('Scanning ${root.path}');
      count += await _scanDirectory(root, onStatus: onStatus);
    }
    return count;
  }

  Future<int> _scanDirectory(
    Directory dir, {
    void Function(String status)? onStatus,
    int depth = 0,
  }) async {
    if (depth > 8) return 0;
    var added = 0;
    try {
      final list = dir.listSync(followLinks: false);
      for (final entity in list) {
        if (entity is Directory) {
          if (entity.path.contains('/Android/data') || entity.path.contains('/Android/obb')) {
            continue;
          }
          added += await _scanDirectory(entity, onStatus: onStatus, depth: depth + 1);
        } else if (entity is File) {
          final ext = p.extension(entity.path).toLowerCase().replaceFirst('.', '');
          final MediaKind? resolved = AppConstants.videoExtensions.contains(ext)
              ? MediaKind.video
              : AppConstants.audioExtensions.contains(ext)
                  ? MediaKind.audio
                  : null;
          if (resolved == null) continue;

          final stat = entity.statSync();
          final title = p.basenameWithoutExtension(entity.path);
          final parentFolder = p.dirname(entity.path);
          final kindCode = resolved.code;

          await _isar.writeTxn(() async {
            final existing = await _isar.dbMediaItems.filter().pathEqualTo(entity.path).findFirst();
            final item = existing ?? DbMediaItem();
            item.path = entity.path;
            item.title = title;
            item.kind = kindCode;
            item.sizeBytes = stat.size;
            item.modifiedMs = stat.modified.millisecondsSinceEpoch;
            item.parentFolder = parentFolder;
            await _isar.dbMediaItems.put(item);
          });
          added++;
        }
      }
    } catch (e) {
      onStatus?.call('Skip ${dir.path}: $e');
    }
    return added;
  }

  Future<void> upsertPlayback({
    required String path,
    required int positionMs,
    required int durationMs,
  }) async {
    await _isar.writeTxn(() async {
      final item = await _isar.dbMediaItems.filter().pathEqualTo(path).findFirst();
      if (item == null) return;
      item.lastPositionMs = positionMs;
      item.lastPlayedMs = DateTime.now().millisecondsSinceEpoch;
      if (durationMs > 0) item.durationMs = durationMs;
      await _isar.dbMediaItems.put(item);
    });
  }

  Future<void> toggleFavorite(String path) async {
    await _isar.writeTxn(() async {
      final item = await _isar.dbMediaItems.filter().pathEqualTo(path).findFirst();
      if (item == null) return;
      item.isFavorite = !item.isFavorite;
      await _isar.dbMediaItems.put(item);
    });
  }
}

final mediaScannerServiceProvider = FutureProvider<MediaScannerService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return MediaScannerService(isar);
});
