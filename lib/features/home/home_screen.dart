import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_player/core/constants/app_constants.dart';
import 'package:sona_player/features/music/music_playback.dart';
import 'package:sona_player/features/media/library_providers.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/media_kind.dart';
import 'package:sona_player/services/media_scanner_service.dart';
import 'package:sona_player/services/permission_service.dart';
import 'package:sona_player/shared/widgets/media_thumbnail_card.dart';
import 'package:sona_player/shared/widgets/section_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _scan(WidgetRef ref) async {
    final perm = ref.read(permissionServiceProvider);
    if (!await perm.ensureLibraryAccess()) return;
    ref.read(scanBusyProvider.notifier).state = true;
    ref.read(scanStatusProvider.notifier).state = 'Scanning…';
    final scanner = await ref.read(mediaScannerServiceProvider.future);
    final n = await scanner.scanCommonRoots(
      onStatus: (s) => ref.read(scanStatusProvider.notifier).state = s,
    );
    ref.read(scanBusyProvider.notifier).state = false;
    ref.read(scanStatusProvider.notifier).state = 'Indexed $n files';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cw = ref.watch(continueWatchingStreamProvider);
    final recent = ref.watch(recentlyPlayedStreamProvider);
    final videos = ref.watch(videoMediaStreamProvider);
    final busy = ref.watch(scanBusyProvider);
    final status = ref.watch(scanStatusProvider);

    return CustomScrollView(
      slivers: [
        SliverAppBar.large(
          title: const Text(AppConstants.appName),
          actions: [
            IconButton(
              onPressed: () => context.push('/search'),
              icon: const Icon(Icons.search_rounded),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    status.isEmpty ? 'Discover your library' : status,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white60),
                  ),
                ),
                FilledButton.icon(
                  onPressed: busy ? null : () => _scan(ref),
                  icon: busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh_rounded),
                  label: Text(busy ? 'Scanning' : 'Scan library'),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: SectionHeader(title: 'Continue watching')),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: cw.when(
              data: (items) => _horizontalList(context, ref, items.where((e) => MediaKind.fromCode(e.kind) == MediaKind.video)),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
            ),
          ),
        ),
        SliverToBoxAdapter(child: SectionHeader(title: 'Recently played')),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: recent.when(
              data: (items) => _horizontalList(context, ref, items),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
            ),
          ),
        ),
        SliverToBoxAdapter(child: SectionHeader(title: 'Trending videos')),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: videos.when(
              data: (items) => _horizontalList(context, ref, items.take(12)),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }

  Widget _horizontalList(BuildContext context, WidgetRef ref, Iterable<DbMediaItem> items) {
    final list = items.toList();
    if (list.isEmpty) {
      return Center(
        child: Text(
          'Nothing yet — run a scan',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white38),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      scrollDirection: Axis.horizontal,
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(width: 14),
      itemBuilder: (context, i) {
        final m = list[i];
        return MediaThumbnailCard(
          item: m,
          heroTag: 'media-${m.path}',
          subtitle: MediaKind.fromCode(m.kind) == MediaKind.video ? 'Video' : 'Audio',
          onTap: () async {
            if (MediaKind.fromCode(m.kind) == MediaKind.video) {
              context.push('/video/player', extra: m.path);
            } else {
              await playAudioItems(ref, [m]);
              if (context.mounted) context.push('/music/now');
            }
          },
        );
      },
    );
  }
}
