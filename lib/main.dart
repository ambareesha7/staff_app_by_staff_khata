import 'package:material_ui/material_ui.dart';
import 'providers/staff_app_provider.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const StaffCompanionApp());
}

class StaffCompanionApp extends StatefulWidget {
  final StaffAppProvider? provider;

  const StaffCompanionApp({super.key, this.provider});

  @override
  State<StaffCompanionApp> createState() => _StaffCompanionAppState();
}

class _StaffCompanionAppState extends State<StaffCompanionApp> {
  late final StaffAppProvider _provider;
  late final bool _ownsProvider;

  @override
  void initState() {
    super.initState();
    _ownsProvider = widget.provider == null;
    _provider = widget.provider ?? StaffAppProvider();
  }

  @override
  void dispose() {
    if (_ownsProvider) _provider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StaffAppScope(
      notifier: _provider,
      child: AnimatedBuilder(
        animation: _provider,
        builder: (context, _) {
          return MaterialApp(
            title: 'StaffKhata Employee',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: _provider.themeMode,
            home: _provider.isAuthenticated
                ? const MainShellScreen()
                : const LoginScreen(),
          );
        },
      ),
    );
  }
}
