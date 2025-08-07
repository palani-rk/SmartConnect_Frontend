import 'package:flutter/material.dart';

class ChannelSearchBar extends StatefulWidget {
  const ChannelSearchBar({
    super.key,
    required this.onSearchChanged,
    this.hintText = 'Search channels...',
  });

  final ValueChanged<String> onSearchChanged;
  final String hintText;

  @override
  State<ChannelSearchBar> createState() => _ChannelSearchBarState();
}

class _ChannelSearchBarState extends State<ChannelSearchBar> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SearchBar(
        controller: _controller,
        focusNode: _focusNode,
        hintText: widget.hintText,
        leading: Icon(
          Icons.search,
          color: colorScheme.onSurfaceVariant,
        ),
        trailing: _controller.text.isNotEmpty
            ? [
                IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  onPressed: () {
                    _controller.clear();
                    widget.onSearchChanged('');
                  },
                ),
              ]
            : null,
        onChanged: widget.onSearchChanged,
        backgroundColor: WidgetStateProperty.all(colorScheme.surfaceContainer),
        surfaceTintColor: WidgetStateProperty.all(Colors.transparent),
        elevation: WidgetStateProperty.all(0),
        side: WidgetStateProperty.all(
          BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        textStyle: WidgetStateProperty.all(theme.textTheme.bodyMedium),
        hintStyle: WidgetStateProperty.all(
          theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}