import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import 'auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _badgeController = TextEditingController(text: '409');
  final _pinController = TextEditingController(text: '8821');
  String? _error;

  @override
  void dispose() {
    _badgeController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await ref
        .read(authControllerProvider.notifier)
        .signIn(badgeCode: _badgeController.text, pin: _pinController.text);
    if (!ok && mounted) {
      setState(() => _error = 'Enter a valid badge ID and 4+ digit PIN.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FieldOpsColors.canvasVoid,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: FieldOpsColors.surfaceBase,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: FieldOpsColors.surfaceBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.engineering,
                          color: FieldOpsColors.industrialAmber,
                          size: 32,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'FIELD-OPS PRO',
                          style: FieldOpsTypography.headline,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Offline-First Asset Intelligence Terminal',
                      style: FieldOpsTypography.caption,
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _badgeController,
                      decoration: const InputDecoration(
                        labelText: 'Technician Badge ID',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _pinController,
                      obscureText: true,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Field Security PIN',
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _error!,
                        style: FieldOpsTypography.caption.copyWith(
                          color: FieldOpsColors.criticalCrimson,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.verified_user),
                      label: const Text('Authenticate Terminal'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
