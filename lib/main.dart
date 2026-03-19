import 'package:flutter/material.dart';
import 'package:newspaper/services/env_service.dart';
import 'screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EnvService.load();

  debugPrint('API KEY: ${EnvService.newsApiKey}');

  runApp(const NewspaperApp());
}

class NewspaperApp extends StatelessWidget {
  const NewspaperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Newspaper',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}