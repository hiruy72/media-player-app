import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:go_router/go_router.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:sona_player/core/providers/isar_provider.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/services/media_scanner_service.dart';
import 'package:sona_player/services/pip_service.dart';
import 'package:sona_player/services/video_player_providers.dart';
import 'package:volume_controller/volume_controller.dart';

class VideoPlayerScreen extends ConsumerStatefulWidget {
  const VideoPlayerScreen({super.key, required this.initialPath});

  final String initialPath;

  @override
  ConsumerState<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends ConsumerState<VideoPlayerScreen> {
  Timer? _saveTimer;
  double _brightness = 0.5;
  double _volume = 0.5;
  final _volumeCtrl = VolumeController();
  double _speed = 1;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final player = ref.read(videoPlayerProvider);
    final path = widget.initialPath;
    if (path.isEmpty) return;

    await player.open(Media(path));
    final isar = await ref.read(isarProvider.future);
    final item = await isar.dbMediaItems.filter().pathEqualTo(path).findFirst();
    final start = item?.lastPositionMs ?? 0;
    if (start > 0) {
      await player.seek(Duration(milliseconds: start));
    }

    _saveTimer = Timer.periodic(const Duration(seconds: 4), (_) => _persistProgress());

    try {
      _brightness = await ScreenBrightness().current;
    } catch (_) {}
    try {
      _volume = await _volumeCtrl.getVolume();
    } catch (_) {}
  }

  Future<void> _persistProgress() async {
    final player = ref.read(videoPlayerProvider);
    final pos = player.state.position;
    final dur = player.state.duration;
    final path = widget.initialPath;
    if (path.isEmpty) return;
    final scanner = MediaScannerService(await ref.read(isarProvider.future));
    await scanner.upsertPlayback(
      path: path,
      positionMs: pos.inMilliseconds,
      durationMs: dur.inMilliseconds,
    );
  }

  Future<void> _pickSubtitle(Player player) async {
    final res = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: const ['srt', 'vtt']);
    final p = res?.files.single.path;
    if (p == null) return;
    await player.setSubtitleTrack(SubtitleTrack.uri(Uri.file(p).toString()));
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    unawaited(_persistProgress());
    unawaited(ScreenBrightness().resetScreenBrightness());
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final player = ref.watch(videoPlayerProvider);
    final videoController = ref.watch(videoControllerProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Video(
              controller: videoController,
              fit: BoxFit.contain,
              wakelock: true,
            ),
          ),
          _SideGestureStrip(
            alignment: Alignment.centerLeft,
            onDelta: (dy) {
              _brightness = (_brightness - dy / 400).clamp(0.05, 1.0).toDouble();
              ScreenBrightness().setScreenBrightness(_brightness);
            },
            label: 'Brightness',
          ),
          _SideGestureStrip(
            alignment: Alignment.centerRight,
            onDelta: (dy) {
              _volume = (_volume - dy / 400).clamp(0.0, 1.0).toDouble();
              _volumeCtrl.setVolume(_volume, showSystemUI: false);
            },
            label: 'Volume',
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomSeekBar(player: player),
          ),
          SafeArea(
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                ),
                const Spacer(),
                PopupMenuButton<double>(
                  initialValue: _speed,
                  icon: const Icon(Icons.speed_rounded, color: Colors.white),
                  onSelected: (v) {
                    setState(() => _speed = v);
                    player.setRate(v);
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 0.75, child: Text('0.75×')),
                    PopupMenuItem(value: 1, child: Text('1×')),
                    PopupMenuItem(value: 1.25, child: Text('1.25×')),
                    PopupMenuItem(value: 1.5, child: Text('1.5×')),
                    PopupMenuItem(value: 2, child: Text('2×')),
                  ],
                ),
                IconButton(
                  onPressed: () => _pickSubtitle(player),
                  icon: const Icon(Icons.subtitles_rounded, color: Colors.white),
                ),
                IconButton(
                  onPressed: () async {
                    await ref.read(pipServiceProvider).enterPictureInPicture();
                  },
                  icon: const Icon(Icons.picture_in_picture_alt_rounded, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SideGestureStrip extends StatelessWidget {
  const _SideGestureStrip({
    required this.alignment,
    required this.onDelta,
    required this.label,
  });

  final Alignment alignment;
  final void Function(double dy) onDelta;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: SizedBox(
        width: 56,
        height: double.infinity,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onVerticalDragUpdate: (d) => onDelta(d.delta.dy),
          child: Center(
            child: RotatedBox(
              quarterTurns: 3,
              child: Text(
                label,
                style: const TextStyle(color: Colors.white24, fontSize: 10),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomSeekBar extends StatelessWidget {
  const _BottomSeekBar({required this.player});

  final Player player;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration>(
      stream: player.stream.position,
      initialData: player.state.position,
      builder: (context, snapPos) {
        return StreamBuilder<Duration>(
          stream: player.stream.duration,
          initialData: player.state.duration,
          builder: (context, snapDur) {
            final pos = snapPos.data ?? Duration.zero;
            final dur = snapDur.data ?? Duration.zero;
            final maxMs = dur.inMilliseconds <= 0 ? 1.0 : dur.inMilliseconds.toDouble();
            return Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withValues(alpha: 0.75)],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(_fmt(pos), style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      const Spacer(),
                      Text(_fmt(dur), style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                  Slider(
                    value: pos.inMilliseconds.toDouble().clamp(0.0, maxMs),
                    max: maxMs,
                    onChanged: (v) => player.seek(Duration(milliseconds: v.round())),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (d.inHours > 0) {
      return '${d.inHours}:$m:$s';
    }
    return '$m:$s';
  }
}
