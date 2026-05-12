import 'package:isar/isar.dart';

part 'db_media_item.g.dart';

@Collection()
class DbMediaItem {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String path;

  late String title;
  late int kind;

  int durationMs = 0;
  int sizeBytes = 0;
  int modifiedMs = 0;

  bool isFavorite = false;
  int lastPositionMs = 0;
  int lastPlayedMs = 0;
  String parentFolder = '';
}
