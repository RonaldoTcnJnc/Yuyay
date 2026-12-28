import 'package:flutter/material.dart';

import 'auth_view_model.dart';
import 'widgets/auth_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _model = AuthViewModel();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _model.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final success = await _model.register(_email.text, _password.text);
    if (!success || !mounted) return;
    await showPrivacyNotice(context);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 470),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: ListenableBuilder(
                  listenable: _model,
                  builder: (context, _) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      EmailField(controller: _email),
                      const SizedBox(height: 16),
                      PasswordField(controller: _password),
                      const SizedBox(height: 16),
                      RoleSelector(
                        selected: _model.role,
                        onSelected: _model.selectRole,
                      ),
                      if (_model.error != null) Text(_model.error!),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        key: const Key('register-button'),
                        label: 'Registrarme',
                        isLoading: _model.isLoading,
                        onPressed: _submit,
                      ),
                    ],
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
