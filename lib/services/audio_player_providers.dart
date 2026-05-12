import 'package:audio_service/audio_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/media_kind.dart';

final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final player = AudioPlayer();
  ref.onDispose(player.dispose);
  return player;
});

/// Builds [AudioSource] list with notification metadata for background playback.
List<AudioSource> buildAudioSourcesFromItems(List<DbMediaItem> items) {
  return items
      .where((e) => MediaKind.fromCode(e.kind) == MediaKind.audio)
      .map(
        (e) => AudioSource.uri(
          Uri.file(e.path),
          tag: MediaItem(
            id: e.path,
            title: e.title,
            album: 'Local library',
            artUri: null,
          ),
        ),
      )
      .toList();
}
