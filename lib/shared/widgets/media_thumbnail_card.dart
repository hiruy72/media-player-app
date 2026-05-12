import 'package:flutter/material.dart';
import 'package:sona_player/core/theme/app_theme.dart';
import 'package:sona_player/models/db_media_item.dart';
import 'package:sona_player/models/media_kind.dart';

class MediaThumbnailCard extends StatelessWidget {
  const MediaThumbnailCard({
    super.key,
    required this.item,
    this.onTap,
    this.heroTag,
    this.subtitle,
  });

  final DbMediaItem item;
  final VoidCallback? onTap;
  final Object? heroTag;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final isVideo = MediaKind.fromCode(item.kind) == MediaKind.video;
    final thumb = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: isVideo
              ? [AppTheme.accentBlue.withValues(alpha: 0.5), AppTheme.accentPurple.withValues(alpha: 0.45)]
              : [AppTheme.accentMagenta.withValues(alpha: 0.45), AppTheme.accentBlue.withValues(alpha: 0.35)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentPurple.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          isVideo ? Icons.movie_rounded : Icons.music_note_rounded,
          size: 40,
          color: Colors.white.withValues(alpha: 0.9),
        ),
      ),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: SizedBox(
          width: 160,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: heroTag != null
                    ? Hero(tag: heroTag!, child: ClipRRect(borderRadius: BorderRadius.circular(20), child: thumb))
                    : ClipRRect(borderRadius: BorderRadius.circular(20), child: thumb),
              ),
              const SizedBox(height: 10),
              Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white54),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
