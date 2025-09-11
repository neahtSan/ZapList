import 'package:flutter/material.dart';
import 'styles/app_theme.dart';
import 'pages/home_page.dart';

void main() => runApp(const ZapListApp());

class ZapListApp extends StatelessWidget {
  const ZapListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZapList',
      theme: appTheme(),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
