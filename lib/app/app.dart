
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'theme/app_theme.dart';

class GuardianApp extends StatelessWidget {
  const GuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SmartGuardian',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: GetIt.I<GoRouter>(),
    );
  }
}
