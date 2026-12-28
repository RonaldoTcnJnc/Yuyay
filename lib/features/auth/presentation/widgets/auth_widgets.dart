import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/auth_validators.dart';
import '../../domain/user_role.dart';

const _labelStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w700,
  color: AppColors.navy,
);

class EmailField extends StatelessWidget {
  const EmailField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Correo', style: _labelStyle),
        const SizedBox(height: 8),
        Semantics(
          label: 'Correo',
          child: TextFormField(
            key: const Key('email-field'),
            controller: controller,
            keyboardType: TextInputType.emailAddress,
            autovalidateMode: AutovalidateMode.onUnfocus,
            validator: validateEmail,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.mail_outline, color: AppColors.blue),
              errorMaxLines: 3,
            ),
          ),
        ),
      ],
    );
  }
}

class PasswordField extends StatefulWidget {
  const PasswordField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Contraseña', style: _labelStyle),
        const SizedBox(height: 8),
        TextFormField(
          key: const Key('password-field'),
          controller: widget.controller,
          obscureText: _obscure,
          autovalidateMode: AutovalidateMode.onUnfocus,
          validator: validatePassword,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock_outline, color: AppColors.blue),
            errorMaxLines: 3,
            suffixIcon: IconButton(
              tooltip: _obscure ? 'Mostrar contraseña' : 'Ocultar contraseña',
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.blue,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class RoleSelector extends StatelessWidget {
  const RoleSelector({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final UserRole selected;
  final ValueChanged<UserRole> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Ingresarás como', style: _labelStyle),
        const SizedBox(height: 8),
        for (final role in UserRole.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Semantics(
              selected: role == selected,
              child: OutlinedButton.icon(
                key: Key('role-${role.name}'),
                onPressed: () => onSelected(role),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: role == selected
                      ? AppColors.blueLight
                      : Colors.white,
                  foregroundColor: AppColors.blueDark,
                ),
                icon: Icon(
                  role == selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                ),
                label: Text(role.label),
              ),
            ),
          ),
      ],
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(62),
        backgroundColor: AppColors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      child: isLoading
          ? const CircularProgressIndicator(semanticsLabel: 'Cargando')
          : Text(
              label,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
    );
  }
}

Future<void> showPrivacyNotice(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: const Text('Aviso de privacidad'),
      content: const Text(
        'Yuyay usará tu correo, tu rol y los datos de tus medicamentos solo '
        'para recordarte las tomas y mostrar tu historial. Esta versión de '
        'prueba no envía ni guarda tus datos.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Entendido'),
        ),
      ],
    ),
  );
}
