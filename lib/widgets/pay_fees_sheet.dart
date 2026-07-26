import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../utils/format.dart';

/// Opens the pay-fees bottom sheet and shows a confirmation snackbar.
Future<void> showPayFees(BuildContext context) async {
  final paid = await showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const PayFeesSheet(),
  );
  if (paid != null && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('M-Pesa: ${kes(paid)} received. Thank you!'),
      ),
    );
  }
}

class PayFeesSheet extends StatefulWidget {
  const PayFeesSheet({super.key});

  @override
  State<PayFeesSheet> createState() => _PayFeesSheetState();
}

class _PayFeesSheetState extends State<PayFeesSheet> {
  final _amount = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pay() async {
    final state = AppState.instance;
    final amt = int.tryParse(_amount.text.trim());
    if (amt == null || amt <= 0) {
      setState(() => _error = 'Enter a valid amount');
      return;
    }
    if (amt > state.feesBalance) {
      setState(() => _error = 'Amount is more than your balance');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    await Future.delayed(const Duration(seconds: 2));
    state.payFees(amt);
    if (!mounted) return;
    Navigator.pop(context, amt);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final text = Theme.of(context).textTheme;
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    if (state.feesBalance == 0) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 64),
            const SizedBox(height: 12),
            Text('You have no outstanding fees',
                style: text.titleMedium, textAlign: TextAlign.center),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 20 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pay fees with M-Pesa',
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('Outstanding balance: ${kes(state.feesBalance)}'),
          const SizedBox(height: 16),
          TextField(
            controller: _amount,
            keyboardType: TextInputType.number,
            enabled: !_loading,
            decoration: InputDecoration(
              labelText: 'Amount (KES)',
              prefixIcon: const Icon(Icons.payments_outlined),
              errorText: _error,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              ActionChip(
                label: const Text('KES 5,000'),
                onPressed: _loading
                    ? null
                    : () => setState(() => _amount.text = '5000'),
              ),
              ActionChip(
                label: const Text('Full balance'),
                onPressed: _loading
                    ? null
                    : () => setState(
                        () => _amount.text = state.feesBalance.toString()),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: _loading ? null : _pay,
              child: _loading
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 12),
                        Text('Check your phone for the M-Pesa prompt...'),
                      ],
                    )
                  : const Text('Pay now'),
            ),
          ),
        ],
      ),
    );
  }
}
