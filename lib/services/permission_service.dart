import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

final permissionServiceProvider = Provider<PermissionService>((ref) {
  return PermissionService();
});

class PermissionService {
  Future<bool> ensureLibraryAccess() async {
    if (await Permission.videos.isGranted && await Permission.audio.isGranted) {
      return true;
    }
    final v = await Permission.videos.request();
    final a = await Permission.audio.request();
    if (v.isGranted && a.isGranted) return true;

    final storage = await Permission.storage.request();
    return storage.isGranted;
  }

  Future<bool> ensureNotifications() async {
    final n = await Permission.notification.request();
    return n.isGranted;
  }
}
