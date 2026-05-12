import 'package:isar/isar.dart';

part 'db_playlist.g.dart';

@Collection()
class DbPlaylist {
  Id id = Isar.autoIncrement;

  late String name;
  List<String> mediaPaths = [];

  int createdMs = 0;
}
