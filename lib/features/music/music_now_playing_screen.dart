import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sona_player/core/theme/app_theme.dart';
import 'package:sona_player/services/audio_player_providers.dart';

class MusicNowPlayingScreen extends ConsumerWidget {
  const MusicNowPlayingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audioPlayerProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              AppTheme.accentPurple.withValues(alpha: 0.4),
              AppTheme.bgDeep,
            ],
            radius: 1.1,
            center: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.expand_more_rounded, size: 32)),
                  const Spacer(),
                  IconButton(
                    onPressed: () async {
                      await player.setShuffleModeEnabled(!player.shuffleModeEnabled);
                    },
                    icon: StreamBuilder<bool>(
                      stream: player.shuffleModeEnabledStream,
                      initialData: player.shuffleModeEnabled,
                      builder: (context, snap) {
                        final on = snap.data ?? false;
                        return Icon(Icons.shuffle_rounded, color: on ? AppTheme.accentBlue : Colors.white70);
                      },
                    ),
                  ),
                ],
              ),
              Expanded(
                child: StreamBuilder<SequenceState?>(
                  stream: player.sequenceStateStream,
                  builder: (context, snap) {
                    final state = snap.data;
                    if (state == null || state.sequence.isEmpty) {
                      return const Center(child: Text('Nothing playing'));
                    }
                    final tag = state.sequence[state.currentIndex].tag;
                    final title = tag is MediaItem ? tag.title : 'Unknown';
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        children: [
                          const SizedBox(height: 12),
                          AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28),
                                gradient: AppTheme.primaryGradient,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.accentPurple.withValues(alpha: 0.45),
                                    blurRadius: 40,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.music_note_rounded, size: 120, color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 24),
                          StreamBuilder<Duration>(
                            stream: player.positionStream,
                            builder: (context, posSnap) {
                              return StreamBuilder<Duration?>(
                                stream: player.durationStream,
                                builder: (context, durSnap) {
                                  final pos = posSnap.data ?? Duration.zero;
                                  final dur = durSnap.data ?? Duration.zero;
                                  final maxMs = dur.inMilliseconds <= 0 ? 1.0 : dur.inMilliseconds.toDouble();
                                  return Column(
                                    children: [
                                      Slider(
                                        value: pos.inMilliseconds.clamp(0, dur.inMilliseconds).toDouble(),
                                        max: maxMs,
                                        onChanged: (v) => player.seek(Duration(milliseconds: v.round())),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        child: Row(
                                          children: [
                                            Text(_fmt(pos)),
                                            const Spacer(),
                                            Text(_fmt(dur)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                iconSize: 36,
                                onPressed: () {
                                  if (player.hasPrevious) player.seekToPrevious();
                                },
                                icon: const Icon(Icons.skip_previous_rounded),
                              ),
                              StreamBuilder<PlayerState>(
                                stream: player.playerStateStream,
                                builder: (context, s) {
                                  final playing = s.data?.playing ?? false;
                                  return Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: () => playing ? player.pause() : player.play(),
                                      child: Ink(
                                        width: 88,
                                        height: 88,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: AppTheme.primaryGradient,
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppTheme.accentBlue.withValues(alpha: 0.35),
                                              blurRadius: 24,
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                          size: 48,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                iconSize: 36,
                                onPressed: () {
                                  if (player.hasNext) player.seekToNext();
                                },
                                icon: const Icon(Icons.skip_next_rounded),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () async {
                                  final next = player.loopMode == LoopMode.off
                                      ? LoopMode.all
                                      : player.loopMode == LoopMode.all
                                          ? LoopMode.one
                                          : LoopMode.off;
                                  await player.setLoopMode(next);
                                },
                                child: StreamBuilder<LoopMode>(
                                  stream: player.loopModeStream,
                                  initialData: player.loopMode,
                                  builder: (context, snap) {
                                    final m = snap.data ?? LoopMode.off;
                                    final label = m == LoopMode.one ? 'Repeat one' : m == LoopMode.all ? 'Repeat all' : 'Repeat off';
                                    return Text(label);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
