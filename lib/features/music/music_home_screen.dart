import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_player/features/media/library_providers.dart';
import 'package:sona_player/features/music/music_playback.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/shared/widgets/section_header.dart';

class MusicHomeScreen extends ConsumerWidget {
  const MusicHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioMediaStreamProvider);
    final playlists = ref.watch(playlistsStreamProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar.large(title: Text('Music')),
          SliverToBoxAdapter(child: SectionHeader(title: 'Your playlists')),
          playlists.when(
            data: (list) {
              if (list.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Create playlists from Settings (sample) or extend with UI.'),
                  ),
                );
              }
              return SliverList.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final p = list[i];
                  return ListTile(
                    leading: const Icon(Icons.queue_music_rounded),
                    title: Text(p.name),
                    subtitle: Text('${p.mediaPaths.length} tracks'),
                  );
                },
              );
            },
            loading: () => const SliverToBoxAdapter(child: LinearProgressIndicator()),
            error: (e, _) => SliverToBoxAdapter(child: Text('$e')),
          ),
          const SliverToBoxAdapter(child: SectionHeader(title: 'Songs')),
          audio.when(
            data: (items) {
              if (items.isEmpty) {
                return const SliverFillRemaining(
                  child: Center(child: Text('No audio files found')),
                );
              }
              return SliverList.builder(
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final m = items[i];
                  return _SongTile(
                    item: m,
                    onPlay: () async {
                      await playAudioItems(ref, [m]);
                      if (context.mounted) context.push('/music/now');
                    },
                  );
                },
              );
            },
            loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
            error: (e, _) => SliverFillRemaining(child: Center(child: Text('$e'))),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _SongTile extends StatelessWidget {
  const _SongTile({required this.item, required this.onPlay});

  final DbMediaItem item;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: Colors.deepPurple.withValues(alpha: 0.35),
        child: const Icon(Icons.music_note_rounded),
      ),
      title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(item.parentFolder, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: IconButton(
        onPressed: onPlay,
        icon: const Icon(Icons.play_circle_fill_rounded, size: 36),
      ),
      onTap: onPlay,
    );
  }
}
