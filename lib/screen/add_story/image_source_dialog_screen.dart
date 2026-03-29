import 'package:flutter/material.dart';
import 'package:story_app/l10n/app_localizations.dart';

class ImageSourceDialogScreen extends StatelessWidget {
  final VoidCallback onGallerySelected;
  final VoidCallback onCameraSelected;
  final VoidCallback onClose;

  const ImageSourceDialogScreen({
    super.key,
    required this.onGallerySelected,
    required this.onCameraSelected,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Transparent background that dismisses dialog when tapped
        GestureDetector(
          onTap: onClose,
          child: Container(color: Colors.black.withValues(alpha: 0.3)),
        ),
        // Bottom sheet content
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Wrap(
                children: [
                  ListTile(
                    leading: const Icon(Icons.photo_library_outlined),
                    title: Text(AppLocalizations.of(context)!.gallery),
                    onTap: () {
                      onGallerySelected();
                      onClose();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_camera_outlined),
                    title: Text(AppLocalizations.of(context)!.camera),
                    onTap: () {
                      onCameraSelected();
                      onClose();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
