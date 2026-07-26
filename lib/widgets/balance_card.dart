import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../utils/format.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.onPay});

  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final s = AppState.instance;
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF0B6E4F), Color(0xFF1AA37A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x440B6E4F),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('Fees balance',
                      style: TextStyle(color: Colors.white70)),
                  const Spacer(),
                  IconButton(
                    onPressed: s.toggleBalance,
                    icon: Icon(
                      s.balanceHidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  s.balanceHidden ? 'KES ••••••' : kes(s.feesBalance),
                  key: ValueKey(s.balanceHidden ? 'hidden' : s.feesBalance),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                s.feesBalance == 0
                    ? 'Fully paid'
                    : 'Semester 1  •  Due 5 Dec',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onPay,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF0B6E4F),
                ),
                icon: const Icon(Icons.payments_outlined),
                label: const Text('Pay fees'),
              ),
            ],
          ),
        );
      },
    );
  }
}
