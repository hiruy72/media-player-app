import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pipChannel = MethodChannel('com.sona.media/pip');

final pipServiceProvider = Provider<PipService>((ref) => PipService());

class PipService {
  Future<bool> enterPictureInPicture({int numerator = 16, int denominator = 9}) async {
    try {
      final ok = await pipChannel.invokeMethod<bool>('enterPip', {
        'numerator': numerator,
        'denominator': denominator,
      });
      return ok ?? false;
    } on PlatformException {
      return false;
    }
  }
}
