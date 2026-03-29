import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:story_app/l10n/app_localizations.dart';
import 'package:story_app/providers/add_story/add_story_provider.dart';
import 'package:story_app/static/add_story_result_state.dart';
import 'package:story_app/style/colors/story_colors.dart';
import 'package:story_app/utils/ui_helper.dart';

class AddStoryScreen extends StatefulWidget {
  final VoidCallback onClose;
  final VoidCallback onUploadSuccess;
  final VoidCallback onShowImageSourceDialog;

  const AddStoryScreen({
    super.key,
    required this.onClose,
    required this.onUploadSuccess,
    required this.onShowImageSourceDialog,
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
