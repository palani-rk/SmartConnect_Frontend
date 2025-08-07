import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/validators.dart';
import '../providers/login_form_provider.dart';

class PasswordField extends ConsumerStatefulWidget {
  const PasswordField({super.key});

  @override
  ConsumerState<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends ConsumerState<PasswordField> {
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
    // Only watch the obscurePassword property to avoid unnecessary rebuilds
    final obscurePassword = ref.watch(
      loginFormNotifierProvider.select((state) => state.obscurePassword)
    );

    return TextFormField(
      controller: _controller,
      focusNode: _focusNode,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: 'Enter your password',
        prefixIcon: const Icon(Icons.lock_outlined),
        suffixIcon: IconButton(
          icon: Icon(
            obscurePassword 
                ? Icons.visibility_outlined 
                : Icons.visibility_off_outlined,
          ),
          onPressed: () {
            ref.read(loginFormNotifierProvider.notifier).togglePasswordVisibility();
          },
          tooltip: obscurePassword ? 'Show password' : 'Hide password',
        ),
        helperText: 'Password must be at least 8 characters',
      ),
      obscureText: obscurePassword,
      textInputAction: TextInputAction.done,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: const [AutofillHints.password],
      validator: Validators.password,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: (value) {
        // Update Riverpod state without causing rebuilds
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(loginFormNotifierProvider.notifier).updatePassword(value);
        });
      },
    );
  }
}