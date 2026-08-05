import 'package:flutter/material.dart';
import 'package:flutter_demo/core/router/app_router.dart';
import 'package:flutter_demo/core/theme/app_theme.dart';
import 'package:flutter_demo/injection/injection.dart';

void main() {
  setupDependencies();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
      routerConfig: _appRouter.config(),
    );
  }
}

