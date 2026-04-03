import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:story_app/config/localization/l10n/app_localizations.dart';
import 'package:story_app/config/style/colors/story_colors.dart';
import 'package:story_app/features/story/data/models/story/story.dart';
import 'package:geocoding/geocoding.dart' as geo;

class DetailBody extends StatefulWidget {
  const DetailBody({super.key, required this.story});

  final Story story;

  @override
  State<DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends State<DetailBody> {
  geo.Placemark? _placemark;

  @override
  void initState() {
    super.initState();
    if (widget.story.lat != null && widget.story.lon != null) {
      _loadAddress(widget.story.lat!, widget.story.lon!);
    }
  }

  Future<void> _loadAddress(double lat, double lon) async {
    try {
      final info = await geo.placemarkFromCoordinates(lat, lon);
      if (info.isNotEmpty) {
        setState(() {
          _placemark = info[0];
        });
      }
    } catch (e) {
      debugPrint('Error get address: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final createdAt = DateTime.tryParse(widget.story.createdAt);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: CachedNetworkImage(
              cacheManager: CacheManager(
                Config('story_cache', stalePeriod: const Duration(days: 7)),
              ),
              imageUrl: widget.story.photoUrl,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) {
                return Container(
                  color: StoryColors.background.color,
                  child: const Center(
                    child: Icon(Icons.broken_image_outlined, size: 48),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.story.name, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(widget.story.description, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 12),
              Text(
                createdAt == null
                    ? widget.story.createdAt
                    : '${AppLocalizations.of(context)!.postedOn} ${createdAt.toLocal()}',
                style: theme.textTheme.labelMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (widget.story.lat != null && widget.story.lon != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.storyLocation,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 250,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: LatLng(widget.story.lat!, widget.story.lon!),
                      zoom: 16,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('story_location'),
                        position: LatLng(widget.story.lat!, widget.story.lon!),
                        onTap: () {
                          _loadAddress(widget.story.lat!, widget.story.lon!);
                        },
                        infoWindow: InfoWindow(
                          title: _placemark?.street ?? widget.story.name,
                          snippet: _placemark != null
                              ? '${_placemark!.subLocality ?? ''}, ${_placemark!.locality ?? ''}'
                              : '${widget.story.lat?.toStringAsFixed(6)}, ${widget.story.lon?.toStringAsFixed(6)}',
                        ),
                      ),
                    },
                    zoomControlsEnabled: false,
                    mapToolbarEnabled: false,
                    myLocationButtonEnabled: false,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
      ],
    );
  }
}
