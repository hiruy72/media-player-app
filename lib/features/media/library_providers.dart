import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:sona_player/core/providers/isar_provider.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/db_playlist.dart';
import 'package:sona_player/models/media_kind.dart';

final playlistsStreamProvider = StreamProvider<List<DbPlaylist>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbPlaylists.where().sortByName().watch(fireImmediately: true);
});

final allMediaStreamProvider = StreamProvider<List<DbMediaItem>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbMediaItems.where().sortByTitle().watch(fireImmediately: true);
});

final videoMediaStreamProvider = StreamProvider<List<DbMediaItem>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbMediaItems
      .filter()
      .kindEqualTo(MediaKind.video.code)
      .sortByTitle()
      .watch(fireImmediately: true);
});

final audioMediaStreamProvider = StreamProvider<List<DbMediaItem>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbMediaItems
      .filter()
      .kindEqualTo(MediaKind.audio.code)
      .sortByTitle()
      .watch(fireImmediately: true);
});

final favoritesStreamProvider = StreamProvider<List<DbMediaItem>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbMediaItems
      .filter()
      .isFavoriteEqualTo(true)
      .sortByLastPlayedMsDesc()
      .watch(fireImmediately: true);
});

final continueWatchingStreamProvider = StreamProvider<List<DbMediaItem>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbMediaItems
      .filter()
      .kindEqualTo(MediaKind.video.code)
      .lastPositionMsGreaterThan(0)
      .sortByLastPlayedMsDesc()
      .watch(fireImmediately: true);
});

final recentlyPlayedStreamProvider = StreamProvider<List<DbMediaItem>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.dbMediaItems
      .filter()
      .lastPlayedMsGreaterThan(0)
      .sortByLastPlayedMsDesc()
      .watch(fireImmediately: true);
});

final scanBusyProvider = StateProvider<bool>((ref) => false);

final scanStatusProvider = StateProvider<String>((ref) => '');
