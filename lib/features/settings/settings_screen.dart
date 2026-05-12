import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:sona_player/core/providers/isar_provider.dart';
import 'package:sona_player/features/media/library_providers.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/db_playlist.dart';
import 'package:sona_player/models/media_kind.dart';
import 'package:sona_player/services/media_scanner_service.dart';
import 'package:sona_player/services/permission_service.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _scan(WidgetRef ref) async {
    final perm = ref.read(permissionServiceProvider);
    if (!await perm.ensureLibraryAccess()) return;
    ref.read(scanBusyProvider.notifier).state = true;
    final scanner = await ref.read(mediaScannerServiceProvider.future);
    await scanner.scanCommonRoots();
    ref.read(scanBusyProvider.notifier).state = false;
  }

  Future<void> _seedPlaylist(WidgetRef ref) async {
    final isar = await ref.read(isarProvider.future);
    final audio = await isar.dbMediaItems.filter().kindEqualTo(MediaKind.audio.code).findAll();
    if (audio.isEmpty) return;
    await isar.writeTxn(() async {
      final p = DbPlaylist()
        ..name = 'My mix'
        ..createdMs = DateTime.now().millisecondsSinceEpoch
        ..mediaPaths = audio.take(20).map((e) => e.path).toList();
      await isar.dbPlaylists.put(p);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final busy = ref.watch(scanBusyProvider);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar.large(title: Text('Settings')),
          SliverList.list(
            children: [
              ListTile(
                leading: const Icon(Icons.folder_open_rounded),
                title: const Text('Storage permissions'),
                subtitle: const Text('Android 13+ uses photo/video/audio permissions. Grant access to index local files.'),
              ),
              ListTile(
                leading: busy
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded),
                title: const Text('Rescan library'),
                onTap: busy ? null : () => _scan(ref),
              ),
              ListTile(
                leading: const Icon(Icons.playlist_add_rounded),
                title: const Text('Create sample playlist'),
                subtitle: const Text('Adds “My mix” from first indexed songs'),
                onTap: () => _seedPlaylist(ref),
              ),
              const Divider(height: 32),
              ListTile(
                leading: const Icon(Icons.info_outline_rounded),
                title: const Text('SONA Player'),
                subtitle: const Text('Local media • media_kit • just_audio • Isar'),
              ),
            ],
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}
