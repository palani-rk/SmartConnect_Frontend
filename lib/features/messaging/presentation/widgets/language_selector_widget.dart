import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/voice_input_provider.dart';
import '../../data/models/voice_input_models.dart';
import '../../../../core/services/speech_transcription_service.dart';

class LanguageSelectorWidget extends ConsumerWidget {
  const LanguageSelectorWidget({
    super.key,
    required this.selectedLanguage,
    required this.onLanguageSelected,
    this.onDismiss,
    this.showAvailableOnly = false,
    this.maxHeight = 200,
  });

  final String selectedLanguage;
  final Function(String) onLanguageSelected;
  final VoidCallback? onDismiss;
  final bool showAvailableOnly;
  final double maxHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final availableLanguagesAsync = ref.watch(availableLanguagesProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant.withOpacity(0.3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.language,
                  size: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Text(
                  'Select Language',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (onDismiss != null)
                  GestureDetector(
                    onTap: onDismiss,
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          // Language list
          Flexible(
            child: availableLanguagesAsync.when(
              data: (languages) => _buildLanguageList(
                context,
                theme,
                colorScheme,
                languages,
              ),
              loading: () => _buildLoadingState(context, theme),
              error: (error, _) => _buildErrorState(context, theme, colorScheme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageList(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    List<LanguageConfig> languages,
  ) {
    final filteredLanguages = showAvailableOnly
        ? languages.where((lang) => lang.deviceSupported).toList()
        : languages;

    if (filteredLanguages.isEmpty) {
      return _buildEmptyState(context, theme, colorScheme);
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: filteredLanguages.length,
      itemBuilder: (context, index) {
        final language = filteredLanguages[index];
        final isSelected = language.code == selectedLanguage;
        
        return _buildLanguageItem(
          context,
          theme,
          colorScheme,
          language,
          isSelected,
        );
      },
    );
  }

  Widget _buildLanguageItem(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    LanguageConfig language,
    bool isSelected,
  ) {
    return InkWell(
      onTap: () => onLanguageSelected(language.code),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Flag emoji
            Container(
              width: 32,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: colorScheme.outline.withOpacity(0.2),
                ),
              ),
              child: Text(
                language.flag,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(width: 12),
            // Language info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    language.displayName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected ? colorScheme.primary : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      if (language.deviceSupported) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Device',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                      ],
                      if (language.whisperSupported) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Cloud',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            // Selection indicator
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: colorScheme.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Loading languages...',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    // Fallback to static language list
    final staticLanguages = LanguageSupport.getAvailableLanguages();
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Icon(
                Icons.warning_amber_outlined,
                size: 16,
                color: colorScheme.error,
              ),
              const SizedBox(width: 8),
              Text(
                'Using offline languages',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.error,
                ),
              ),
            ],
          ),
        ),
        ...staticLanguages.map(
          (language) => _buildLanguageItem(
            context,
            theme,
            colorScheme,
            language,
            language.code == selectedLanguage,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.language_outlined,
            color: colorScheme.onSurfaceVariant,
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            'No languages available',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          if (showAvailableOnly) ...[
            const SizedBox(height: 4),
            Text(
              'Try enabling cloud transcription',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Compact version for inline use
class CompactLanguageSelectorWidget extends ConsumerWidget {
  const CompactLanguageSelectorWidget({
    super.key,
    required this.selectedLanguage,
    required this.onLanguageSelected,
    this.showLabel = true,
  });

  final String selectedLanguage;
  final Function(String) onLanguageSelected;
  final bool showLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final availableLanguagesAsync = ref.watch(availableLanguagesProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return availableLanguagesAsync.when(
      data: (languages) {
        final selectedLang = languages.firstWhere(
          (lang) => lang.code == selectedLanguage,
          orElse: () => languages.first,
        );

        return PopupMenuButton<String>(
          onSelected: onLanguageSelected,
          itemBuilder: (context) => languages
              .map(
                (language) => PopupMenuItem<String>(
                  value: language.code,
                  child: Row(
                    children: [
                      Text(language.flag, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 8),
                      Text(language.displayName),
                      if (language.code == selectedLanguage) ...[
                        const Spacer(),
                        Icon(
                          Icons.check,
                          color: colorScheme.primary,
                          size: 16,
                        ),
                      ],
                    ],
                  ),
                ),
              )
              .toList(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: colorScheme.outline.withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(selectedLang.flag, style: const TextStyle(fontSize: 14)),
                if (showLabel) ...[
                  const SizedBox(width: 4),
                  Text(
                    selectedLang.displayName.split(' ')[0], // First word only
                    style: theme.textTheme.labelSmall,
                  ),
                ],
                const SizedBox(width: 2),
                Icon(
                  Icons.arrow_drop_down,
                  size: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        );
      },
      loading: () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: SizedBox(
          width: 12,
          height: 12,
          child: CircularProgressIndicator(
            strokeWidth: 1,
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.colorScheme.primary,
            ),
          ),
        ),
      ),
      error: (_, __) => Icon(
        Icons.language,
        size: 20,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}