import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_player/features/media/library_providers.dart';
import 'package:sona_player/features/music/music_playback.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/media_kind.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<DbMediaItem> _filter(List<DbMediaItem> all) {
    if (_q.trim().isEmpty) return all.take(80).toList();
    final lower = _q.toLowerCase();
    return all.where((e) => e.title.toLowerCase().contains(lower) || e.path.toLowerCase().contains(lower)).take(200).toList();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(allMediaStreamProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => context.pop()),
        title: TextField(
          controller: _controller,
          autofocus: true,
          decoration: const InputDecoration.collapsed(hintText: 'Search titles & paths'),
          onChanged: (v) => setState(() => _q = v),
        ),
      ),
      body: async.when(
        data: (items) {
          final filtered = _filter(items);
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 24),
            itemCount: filtered.length,
            itemBuilder: (context, i) {
              final m = filtered[i];
              final isVideo = MediaKind.fromCode(m.kind) == MediaKind.video;
              return ListTile(
                leading: Icon(isVideo ? Icons.movie_rounded : Icons.music_note_rounded),
                title: Text(m.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(m.parentFolder, maxLines: 1, overflow: TextOverflow.ellipsis),
                onTap: () async {
                  if (isVideo) {
                    context.push('/video/player', extra: m.path);
                  } else {
                    await playAudioItems(ref, [m]);
                    if (context.mounted) context.push('/music/now');
                  }
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
      ),
    );
  }
}
