import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/class_card.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
  late int _day = DateTime.now().weekday > 5 ? 1 : DateTime.now().weekday;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final list = sessions.where((s) => s.day == _day).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Text(
              'Timetable',
              style:
                  text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Year 3, Semester 1', style: text.bodyMedium),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _days.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                return ChoiceChip(
                  label: Text(_days[i]),
                  selected: _day == i + 1,
                  onSelected: (_) => setState(() => _day = i + 1),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: list.isEmpty
                  ? const Center(
                      key: ValueKey('empty'),
                      child: Text('No classes. Enjoy your free day!'),
                    )
                  : ListView.builder(
                      key: ValueKey(_day),
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                      itemCount: list.length,
                      itemBuilder: (context, i) => ClassCard(list[i]),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
