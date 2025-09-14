enum ZaplistRoute {
  home(name: '/'),
  taskDetail(name: '/task_detail');

  final String name;

  const ZaplistRoute({required this.name});
}
