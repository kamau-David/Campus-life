import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/announcement_card.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  static const _filters = ['All', 'Exams', 'Fees', 'Events', 'Campus'];
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final list = _filter == 'All'
        ? announcements
        : announcements.where((a) => a.category == _filter).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Text(
              'Announcements',
              style:
                  text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final f = _filters[i];
                return ChoiceChip(
                  label: Text(f),
                  selected: _filter == f,
                  onSelected: (_) => setState(() => _filter = f),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: ListView.builder(
                key: ValueKey(_filter),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                itemCount: list.length,
                itemBuilder: (context, i) => AnnouncementCard(
                  list[i],
                  heroTag: 'news-${list[i].id}',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
