import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:story_app/config/localization/l10n/app_localizations.dart';
import 'package:story_app/config/style/colors/story_colors.dart';
import 'package:story_app/features/story/data/models/story/story.dart';

class ItemStory extends StatelessWidget {
  const ItemStory({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final createdAt = DateTime.tryParse(story.createdAt);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: CachedNetworkImage(
                  cacheManager: CacheManager(
                    Config('story_cache', stalePeriod: const Duration(days: 7)),
                  ),
                  progressIndicatorBuilder: (context, url, progress) {
                    return Container(
                      color: StoryColors.background.color,
                      child: Center(
                        child: CircularProgressIndicator(
                          value: progress.progress,
                        ),
                      ),
                    );
                  },
                  imageUrl: story.photoUrl,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) {
                    return Container(
                      color: StoryColors.background.color,
                      child: const Center(
                        child: Icon(Icons.broken_image_outlined, size: 40),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(story.name, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              story.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              createdAt == null
                  ? story.createdAt
                  : '${AppLocalizations.of(context)!.postedOn} ${createdAt.toLocal()}',
              style: theme.textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }
}
