import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../providers/staff_app_provider.dart';
import '../services/staff_api_service.dart';
import '../theme/app_colors.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serverController = TextEditingController();
  final _employeeIdController = TextEditingController();
  final _pinController = TextEditingController();

  bool _obscurePin = true;
  String? _errorMessage;

  @override
  void dispose() {
    _serverController.dispose();
    _employeeIdController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _submitLogin() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _errorMessage = null);

    try {
      await ref.read(staffAppProvider.notifier).login(
        serverUrl: _serverController.text.trim(),
        employeeId: _employeeIdController.text.trim(),
        pin: _pinController.text.trim(),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final isBusy = ref.watch(staffAppProvider.select((s) => s.isBusy));

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.badge_rounded,
                          size: 40,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'StaffKhata Employee Portal',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sign in with your StaffKhata Server URL and Employee ID',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _serverController,
                              keyboardType: TextInputType.url,
                              decoration: const InputDecoration(
                                labelText: 'StaffKhata Server URL',
                                hintText: 'https://api.example.com',
                                prefixIcon: Icon(Icons.dns_rounded),
                              ),
                              validator: (val) {
                                try {
                                  StaffApiService.parseAndValidateBaseUrl(
                                    val ?? '',
                                  );
                                  return null;
                                } on StaffApiException catch (e) {
                                  return e.message;
                                }
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _employeeIdController,
                              decoration: const InputDecoration(
                                labelText: 'Employee ID / Phone',
                                hintText: 'EMP-001',
                                prefixIcon: Icon(Icons.person_outline_rounded),
                              ),
                              validator: (val) {
                                if ((val ?? '').trim().isEmpty) {
                                  return 'Enter your Employee ID or Phone';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _pinController,
                              obscureText: _obscurePin,
                              decoration: InputDecoration(
                                labelText: 'PIN / Password (Optional)',
                                prefixIcon: const Icon(Icons.lock_outline_rounded),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePin
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                  onPressed: () => setState(
                                      () => _obscurePin = !_obscurePin),
                                ),
                              ),
                            ),
                            if (_errorMessage != null) ...[
                              const SizedBox(height: 14),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.absentLight,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppColors.absent.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  _errorMessage!,
                                  style: const TextStyle(
                                    color: AppColors.absent,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 18),
                            ElevatedButton.icon(
                              onPressed: isBusy ? null : _submitLogin,
                              icon: isBusy
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(Icons.login_rounded),
                              label: Text(isBusy ? 'Signing In...' : 'Sign In'),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => ref
                                      .read(staffAppProvider.notifier)
                                      .loginWithDummyData(),
                              icon: const Icon(Icons.science_outlined),
                              label: const Text('Continue with Demo Data'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
