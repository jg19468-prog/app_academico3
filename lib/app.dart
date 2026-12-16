import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class App extends StatelessWidget {
  const App({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Notas ITSI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Color.fromARGB(255, 19, 187, 216)),
      routerConfig: router,
    );
  }
}
