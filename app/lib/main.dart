import 'package:flutter/material.dart';
import 'package:app/feature/ui/theme/app_theme.dart';
import 'package:app/feature/router/constant.dart';

void main() => runApp(const ZapListApp());

class ZapListApp extends StatelessWidget {
  const ZapListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZapList',
      theme: appTheme(),
      routes: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
