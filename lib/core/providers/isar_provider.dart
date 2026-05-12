import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sona_player/core/constants/app_constants.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/db_playlist.dart';

final isarProvider = FutureProvider<Isar>((ref) async {
  final dir = await getApplicationSupportDirectory();
  return Isar.open(
    [DbMediaItemSchema, DbPlaylistSchema],
    directory: dir.path,
    name: AppConstants.isarName,
  );
});
