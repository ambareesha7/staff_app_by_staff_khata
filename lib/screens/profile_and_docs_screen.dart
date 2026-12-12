import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../models/staff_profile.dart';
import '../providers/staff_app_provider.dart';
import '../theme/app_colors.dart';

class ProfileAndDocsScreen extends ConsumerWidget {
  const ProfileAndDocsScreen({super.key});

  Future<void> _showDocumentDialog(
    BuildContext context,
    StaffDocument doc,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(doc.title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _kvRow('Document Type', doc.documentType),
              _kvRow('File Name', doc.fileName),
              _kvRow('Size', doc.formattedSize),
              if (doc.fileUrl.isNotEmpty) _kvRow('URL / Path', doc.fileUrl),
              if (doc.notes.isNotEmpty) _kvRow('Notes', doc.notes),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final app = ref.watch(staffAppProvider);
    final profile = app.profile;
    if (profile == null) {
      return const SizedBox.shrink();
    }
    final docs = app.documents;
    final currency = app.currencySymbol;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Digital Staff Identity Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      'STAFF IDENTITY CARD',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.primaryLight,
                        fontSize: 11,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: profile.isActive
                          ? AppColors.present.withValues(alpha: 0.25)
                          : AppColors.absent.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      profile.isActive ? 'ACTIVE' : 'INACTIVE',
                      style: TextStyle(
                        color: profile.isActive
                            ? AppColors.presentLight
                            : AppColors.absentLight,
                        fontSize: 10.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                profile.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${profile.role} · ${profile.department}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 6,
                children: [
                  Text(
                    'ID: ${profile.employeeId}',
                    style: const TextStyle(
                      color: AppColors.primaryLight,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.5,
                    ),
                  ),
                  Text(
                    app.businessName,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Work & Salary Details
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Work & Compensation',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const Divider(height: 18),
                _kvRow('Salary Type', profile.salaryType),
                _kvRow(
                  'Base Salary',
                  '$currency${_fmtAmount(profile.baseSalary)}',
                ),
                _kvRow('Shift Timings',
                    '${profile.shiftStart} - ${profile.shiftEnd}'),
                _kvRow(
                  'Expected Hours / Day',
                  '${_fmtAmount(profile.expectedHoursPerDay)} hrs',
                ),
                if (profile.isOvertimePayEnabled && profile.overtimeRate != null)
                  _kvRow(
                    'Overtime Rate',
                    '$currency${_fmtAmount(profile.overtimeRate!)} / hr',
                  ),
                if (profile.joiningDate != null)
                  _kvRow('Joining Date', _fmtDate(profile.joiningDate!)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Personal & Contact Info
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Contact & Identity Details',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const Divider(height: 18),
                _kvRow('Phone',
                    profile.phone.isNotEmpty ? profile.phone : 'Not provided'),
                _kvRow('Email',
                    profile.email.isNotEmpty ? profile.email : 'Not provided'),
                if (profile.aadhaarNumber.isNotEmpty)
                  _kvRow('Aadhaar', profile.maskedAadhaar),
                if (profile.panNumber.isNotEmpty)
                  _kvRow('PAN', profile.panNumber),
                if (profile.bankDetails.isNotEmpty)
                  _kvRow('Bank / UPI', profile.bankDetails),
                if (profile.address.isNotEmpty)
                  _kvRow('Address', profile.address),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Documents Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Uploaded Documents (${docs.length})',
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const Divider(height: 18),
                if (docs.isEmpty)
                  const Text(
                    'No HR documents uploaded.',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  )
                else
                  ...docs.map(
                    (doc) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.description_outlined,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        doc.title,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        '${doc.documentType} · ${doc.formattedSize}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _showDocumentDialog(context, doc),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Server Connection Info & Logout
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _kvRow('Connected Server', app.serverBaseUrl),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    await ref
                        .read(staffAppProvider.notifier)
                        .resetEnrolledFace();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Face enrollment cleared. Next check-in will re-enroll your face.',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: const Icon(Icons.face_retouching_off_rounded),
                  label: const Text('Reset Enrolled Face'),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => ref.read(staffAppProvider.notifier).logout(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.absent,
                    side: const BorderSide(color: AppColors.absent),
                  ),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Sign Out'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  static Widget _kvRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(label,
                style: const TextStyle(fontSize: 13, color: Colors.grey)),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  static String _fmtAmount(double v) =>
      v.toStringAsFixed(v == v.roundToDouble() ? 0 : 2);

  static String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}
