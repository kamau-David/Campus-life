import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/announcement_card.dart';
import '../widgets/balance_card.dart';
import '../widgets/class_card.dart';
import '../widgets/net_image.dart';
import '../widgets/pay_fees_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final void Function(int index) onNavigate;

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  ClassSession? _nextClass() {
    final weekday = DateTime.now().weekday;
    final day = weekday > 5 ? 1 : weekday;
    final today = sessions.where((s) => s.day == day).toList();
    return today.isEmpty ? null : today.first;
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final next = _nextClass();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          // Header
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: cs.primaryContainer,
                child: Text(
                  currentStudent.name[0],
                  style: TextStyle(
                    color: cs.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${_greeting()},', style: text.bodyMedium),
                  Text(
                    currentStudent.name,
                    style: text.titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const Spacer(),
              IconButton.filledTonal(
                onPressed: () => onNavigate(2),
                icon: const Badge(
                  label: Text('3'),
                  child: Icon(Icons.notifications_outlined),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Banner
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 140,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const NetImage(bannerUrl),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Color(0xCC000000)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 16,
                    bottom: 14,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Meru Tech Fest 2026',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Saturday  •  Main Hall  •  Free entry',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Fees
          BalanceCard(onPay: () => showPayFees(context)),
          const SizedBox(height: 20),

          // Quick actions
          Row(
            children: [
              _QuickAction(Icons.calendar_month_outlined, 'Timetable',
                  () => onNavigate(1)),
              _QuickAction(Icons.payments_outlined, 'Pay fees',
                  () => showPayFees(context)),
              _QuickAction(
                  Icons.campaign_outlined, 'News', () => onNavigate(2)),
              _QuickAction(
                  Icons.restaurant_outlined, 'Menu', () => onNavigate(3)),
            ],
          ),
          const SizedBox(height: 20),

          // Next class
          _SectionTitle('Next class',
              action: 'Timetable', onAction: () => onNavigate(1)),
          const SizedBox(height: 8),
          if (next != null)
            ClassCard(next)
          else
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No classes today. Enjoy your free day!'),
              ),
            ),
          const SizedBox(height: 12),

          // News
          _SectionTitle('Latest news',
              action: 'See all', onAction: () => onNavigate(2)),
          const SizedBox(height: 8),
          AnnouncementCard(announcements[0], heroTag: 'home-${announcements[0].id}'),
          AnnouncementCard(announcements[1], heroTag: 'home-${announcements[1].id}'),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: cs.onPrimaryContainer),
              ),
              const SizedBox(height: 8),
              Text(label, style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}
