import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sona_player/core/theme/app_theme.dart';
import 'package:sona_player/services/audio_player_providers.dart';
import 'package:sona_player/shared/widgets/glass_container.dart';

class MiniMusicPlayer extends ConsumerWidget {
  const MiniMusicPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audioPlayerProvider);
    return StreamBuilder<SequenceState?>(
      stream: player.sequenceStateStream,
      builder: (context, snap) {
        final state = snap.data;
        final empty = state == null || state.sequence.isEmpty;
        if (empty) return const SizedBox.shrink();

        final idx = state.currentIndex;
        final tag = state.sequence[idx].tag;
        final title = tag is MediaItem ? tag.title : 'Now playing';

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: GlassContainer(
            borderRadius: 22,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: AppTheme.primaryGradient,
                  ),
                  child: const Icon(Icons.music_note_rounded, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.push('/music/now'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        StreamBuilder<PlayerState>(
                          stream: player.playerStateStream,
                          builder: (context, s) {
                            final playing = s.data?.playing ?? false;
                            return Text(
                              playing ? 'Playing' : 'Paused',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white54),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                StreamBuilder<PlayerState>(
                  stream: player.playerStateStream,
                  builder: (context, s) {
                    final playing = s.data?.playing ?? false;
                    return IconButton.filledTonal(
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.08),
                      ),
                      onPressed: () => playing ? player.pause() : player.play(),
                      icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
