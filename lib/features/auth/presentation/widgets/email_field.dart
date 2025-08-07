import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/validators.dart';
import '../providers/login_form_provider.dart';

class EmailField extends ConsumerStatefulWidget {
  const EmailField({super.key});

  @override
  ConsumerState<EmailField> createState() => _EmailFieldState();
}

class _EmailFieldState extends ConsumerState<EmailField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      focusNode: _focusNode,
      decoration: const InputDecoration(
        labelText: 'Email Address',
        hintText: 'Enter your email',
        prefixIcon: Icon(Icons.email_outlined),
        helperText: 'Enter your registered email address',
      ),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      enableSuggestions: true,
      autofillHints: const [AutofillHints.email],
      validator: Validators.email,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: (value) {
        // Update Riverpod state without causing rebuilds
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(loginFormNotifierProvider.notifier).updateEmail(value);
        });
      },
    );
  }
}