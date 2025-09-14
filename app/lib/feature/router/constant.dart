import 'package:app/feature/home/presentation/page/home_page.dart';
import 'package:app/feature/task_detail/presentation/page/task_detail_page.dart';
import 'package:app/feature/router/domain/enum/zaplist_route.dart';
import 'package:flutter/material.dart';

Map<String, WidgetBuilder> appRouter = {
  ZaplistRoute.home.name: (context) => const HomePage(),
  ZaplistRoute.taskDetail.name: (context) => const TaskDetailPage(tag: 'task_detail'),
};