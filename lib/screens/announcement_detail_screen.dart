import 'package:flutter/material.dart';

import '../models/models.dart';
import '../utils/format.dart';

class AnnouncementDetailScreen extends StatelessWidget {
  const AnnouncementDetailScreen(this.a, {super.key, required this.heroTag});

  final Announcement a;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    final color = categoryColor(a.category);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Announcement')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Hero(
                tag: heroTag,
                child: CircleAvatar(
                  radius: 28,
                  backgroundColor: color.withAlpha(40),
                  child:
                      Icon(categoryIcon(a.category), color: color, size: 28),
                ),
              ),
              const SizedBox(width: 12),
              Chip(label: Text(a.category)),
              const Spacer(),
              Text(a.date, style: text.labelLarge),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            a.title,
            style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(a.body, style: text.bodyLarge?.copyWith(height: 1.5)),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                behavior: SnackBarBehavior.floating,
                content: Text('Link copied'),
              ),
            ),
            icon: const Icon(Icons.share_outlined),
            label: const Text('Share'),
          ),
        ],
      ),
    );
  }
}
