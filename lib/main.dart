import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'providers/staff_app_provider.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    const ProviderScope(
      child: StaffCompanionApp(),
    ),
  );
}

class StaffCompanionApp extends ConsumerWidget {
  const StaffCompanionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(staffAppProvider.select((s) => s.themeMode));
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'StaffKhata Employee',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
