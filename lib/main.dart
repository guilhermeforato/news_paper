import 'package:flutter/material.dart';
import 'screens/home_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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