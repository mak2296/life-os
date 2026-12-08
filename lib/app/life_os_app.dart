import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class LifeOsApp extends StatelessWidget {
  const LifeOsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Life OS',
      debugShowCheckedModeBanner: false,
      theme: LifeOsTheme.dark,
      routerConfig: appRouter,
    );
  }
}

