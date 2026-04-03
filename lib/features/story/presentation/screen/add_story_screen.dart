import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/config/localization/l10n/app_localizations.dart';
import 'package:story_app/features/story/presentation/provider/add_story_provider.dart';
import 'package:story_app/config/static/add_story_result_state.dart';
import 'package:story_app/config/style/colors/story_colors.dart';
import 'package:story_app/utils/ui_helper.dart';
import 'package:story_app/config/flavor/flavor_config.dart';

class AddStoryScreen extends StatefulWidget {
  final VoidCallback onClose;
  final VoidCallback onUploadSuccess;
  final VoidCallback onShowImageSourceDialog;
  final VoidCallback onOpenMap;

  const AddStoryScreen({
    super.key,
    required this.onClose,
    required this.onUploadSuccess,
    required this.onShowImageSourceDialog,
    required this.onOpenMap,
  });

  @override
  State<AddStoryScreen> createState() => _AddStoryScreenState();
}

class _AddStoryScreenState extends State<AddStoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final provider = context.read<AddStoryProvider>();
    await provider.uploadStory(description: _descriptionController.text.trim());

    if (!mounted) return;
    final state = provider.resultState;

    if (state is AddStoryErrorState) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(state.message)));
      return;
    }

    if (state is AddStorySuccessState) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(state.message)));
      provider.clearState();
      widget.onUploadSuccess();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<AddStoryProvider>();
    final resultState = provider.resultState;
    final isUploading = resultState is AddStoryLoadingState;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.addStory),
        leading: IconButton(
          onPressed: widget.onClose,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              StoryColors.accent.color.withValues(alpha: 0.08),
              theme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.addStory,
                            style: theme.textTheme.headlineSmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppLocalizations.of(context)!.addStoryFormSubtitle,
                            style: theme.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          GestureDetector(
                            onTap: widget.onShowImageSourceDialog,
                            child: Container(
                              height: 180,
                              decoration: BoxDecoration(
                                color: theme.cardColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: StoryColors.textSecondary.color
                                      .withValues(alpha: 0.25),
                                ),
                              ),
                              child: provider.imagePath == null
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.add_a_photo_outlined,
                                          size: 44,
                                          color: StoryColors.primary.color,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          AppLocalizations.of(
                                            context,
                                          )!.choosePhoto,
                                          style: theme.textTheme.titleSmall,
                                        ),
                                      ],
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        File(provider.imagePath!),
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _descriptionController,
                            maxLines: 4,
                            decoration: InputDecoration(
                              labelText: AppLocalizations.of(
                                context,
                              )!.descriptionField,
                              alignLabelWithHint: true,
                            ),
                            validator: validateDescription,
                          ),
                          const SizedBox(height: 16),
                          if (FlavorConfig.instance.canAddLocation)
                            OutlinedButton.icon(
                              onPressed: widget.onOpenMap,
                              icon: const Icon(Icons.location_on_outlined),
                              label: Text(
                                AppLocalizations.of(context)!.selectLocation,
                              ),
                            )
                          else
                            OutlinedButton.icon(
                              onPressed: null,
                              icon: const Icon(Icons.location_on_outlined),
                              label: Text(
                                AppLocalizations.of(context)!.selectLocation,
                              ),
                            ),
                          Text(
                            FlavorConfig.instance.canAddLocation
                                ? '(Opsional)'
                                : '(Hanya tersedia di versi Pro)',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: FlavorConfig.instance.canAddLocation
                                  ? StoryColors.textSecondary.color
                                  : StoryColors.primary.color,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (provider.latitude != null &&
                              provider.longitude != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: StoryColors.primary.color.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: StoryColors.primary.color,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: StoryColors.primary.color,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Lokasi Terpilih',
                                            style: theme.textTheme.labelSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          Text(
                                            '${provider.latitude?.toStringAsFixed(6)}, ${provider.longitude?.toStringAsFixed(6)}',
                                            style: theme.textTheme.labelSmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: provider.clearLocation,
                                      icon: const Icon(Icons.close),
                                      constraints: const BoxConstraints(),
                                      padding: EdgeInsets.zero,
                                      iconSize: 18,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: isUploading ? null : _submit,
                            child: isUploading
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    AppLocalizations.of(context)!.submitButton,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
