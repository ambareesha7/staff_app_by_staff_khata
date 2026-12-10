import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../models/salary_slip_model.dart';
import '../providers/staff_app_provider.dart';
import '../theme/app_colors.dart';

class _PaySegmentNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void select(int index) => state = index;
}

final _paySegmentProvider = NotifierProvider<_PaySegmentNotifier, int>(
  _PaySegmentNotifier.new,
);

class PayAndKhataScreen extends ConsumerWidget {
  const PayAndKhataScreen({super.key});

  Future<void> _showSlipDetailDialog(
    BuildContext context,
    StaffSalarySlip slip,
    String currency,
    bool isOtEnabled,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text('${slip.monthLabel} Payslip'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _kvRow(
                'Payable Days',
                '${_fmtAmount(slip.payableDays)} / ${slip.totalDays}',
              ),
              const Divider(height: 16),
              const Text(
                'Earnings',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              _kvRow('Base Earnings', '$currency${_fmtAmount(slip.baseEarnings)}'),
              if (isOtEnabled && slip.overtimeHours > 0) ...[
                _kvRow('Overtime Hours', '${_fmtAmount(slip.overtimeHours)} hrs'),
                _kvRow(
                  'Overtime Pay',
                  '$currency${_fmtAmount(slip.overtimeEarnings)}',
                ),
              ],
              if (slip.bonuses > 0)
                _kvRow('Bonuses', '$currency${_fmtAmount(slip.bonuses)}'),
              _kvRow('Gross Salary', '$currency${_fmtAmount(slip.grossSalary)}'),
              const Divider(height: 16),
              const Text(
                'Deductions',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              _kvRow(
                'Advance Recovery',
                '-$currency${_fmtAmount(slip.advanceDeductions)}',
              ),
              if (slip.otherDeductions > 0)
                _kvRow(
                  'Other Deductions',
                  '-$currency${_fmtAmount(slip.otherDeductions)}',
                ),
              const Divider(height: 16),
              _kvRow(
                'Net Payable',
                '$currency${_fmtAmount(slip.netPayable)}',
                highlightColor: AppColors.primary,
              ),
              _kvRow('Status', slip.isPaid ? 'Paid' : 'Pending'),
              if (slip.isPaid && slip.paymentMode.isNotEmpty)
                _kvRow('Payment Mode', slip.paymentMode),
              if (slip.isPaid && slip.referenceNumber.isNotEmpty)
                _kvRow('Reference / UTR', slip.referenceNumber),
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
    final selectedSegment = ref.watch(_paySegmentProvider);
    final segmentNotifier = ref.read(_paySegmentProvider.notifier);
    final currency = app.currencySymbol;
    final slips = app.salarySlips;
    final advances = app.advances;
    final outstanding = app.outstandingAdvanceBalance;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text('Salary Slips (${slips.length})'),
              selected: selectedSegment == 0,
              onSelected: (_) => segmentNotifier.select(0),
            ),
            ChoiceChip(
              label: Text('Advance Khata (${advances.length})'),
              selected: selectedSegment == 1,
              onSelected: (_) => segmentNotifier.select(1),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (selectedSegment == 0) ...[
          if (slips.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No salary slips published yet.',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ),
            )
          else
            ...slips.map(
              (slip) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    onTap: () => _showSlipDetailDialog(
                      context,
                      slip,
                      currency,
                      profile.isOvertimePayEnabled,
                    ),
                    title: Text(
                      slip.monthLabel,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Payable Days: ${_fmtAmount(slip.payableDays)} · Net: $currency${_fmtAmount(slip.netPayable)}',
                      style: const TextStyle(fontSize: 12.5),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: slip.isPaid
                            ? AppColors.presentLight
                            : AppColors.halfDayLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        slip.isPaid ? 'Paid' : 'Pending',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: slip.isPaid
                              ? AppColors.present
                              : AppColors.halfDay,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ] else ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: outstanding > 0
                  ? AppColors.absentLight
                  : AppColors.presentLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (outstanding > 0 ? AppColors.absent : AppColors.present)
                    .withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Outstanding Advance',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Balance recovered from future salary',
                        style: TextStyle(fontSize: 11.5, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$currency${_fmtAmount(outstanding)}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: outstanding > 0
                        ? AppColors.advanceDebit
                        : AppColors.creditGreen,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (advances.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No advance transactions recorded.',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ),
            )
          else
            ...advances.map((adv) {
              final isGiven = adv.type == StaffAdvanceType.given;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isGiven
                          ? AppColors.absentLight
                          : AppColors.presentLight,
                      child: Icon(
                        isGiven
                            ? Icons.arrow_upward_rounded
                            : Icons.arrow_downward_rounded,
                        color: isGiven
                            ? AppColors.advanceDebit
                            : AppColors.creditGreen,
                        size: 18,
                      ),
                    ),
                    title: Text(
                      isGiven ? 'Advance Taken' : 'Repaid / Recovered',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      '${_fmtDate(adv.date)} · ${adv.paymentMode}${adv.remarks.isNotEmpty ? " · ${adv.remarks}" : ""}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Text(
                      '${isGiven ? "+" : "-"}$currency${_fmtAmount(adv.amount)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isGiven
                            ? AppColors.advanceDebit
                            : AppColors.creditGreen,
                      ),
                    ),
                  ),
                ),
              );
            }),
        ],
      ],
    );
  }

  Widget _kvRow(String label, String value, {Color? highlightColor}) {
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
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: highlightColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _fmtAmount(double v) =>
      v.toStringAsFixed(v == v.roundToDouble() ? 0 : 2);

  String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}
