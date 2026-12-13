import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers/core_providers.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class FieldOpsApp extends ConsumerStatefulWidget {
  const FieldOpsApp({super.key, this.seedOnStartup = true});

  final bool seedOnStartup;

  @override
  ConsumerState<FieldOpsApp> createState() => _FieldOpsAppState();
}

class _FieldOpsAppState extends ConsumerState<FieldOpsApp> {
  @override
  void initState() {
    super.initState();
    if (widget.seedOnStartup) {
      unawaited(ref.read(demoSeedServiceProvider).seedIfEmpty());
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'FieldOps Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.bioIndustrialDark,
      routerConfig: router,
    );
  }
}
