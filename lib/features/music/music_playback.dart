import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/services/audio_player_providers.dart';

Future<void> playAudioItems(WidgetRef ref, List<DbMediaItem> items) async {
  final player = ref.read(audioPlayerProvider);
  final sources = buildAudioSourcesFromItems(items);
  if (sources.isEmpty) return;
  await player.setAudioSource(ConcatenatingAudioSource(children: sources));
  await player.play();
}
