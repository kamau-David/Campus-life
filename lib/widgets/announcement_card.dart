import 'package:flutter/material.dart';

import '../models/models.dart';
import '../screens/announcement_detail_screen.dart';
import '../utils/format.dart';

class AnnouncementCard extends StatelessWidget {
  const AnnouncementCard(this.a, {super.key, required this.heroTag});

  final Announcement a;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    final color = categoryColor(a.category);
    final text = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => AnnouncementDetailScreen(a, heroTag: heroTag),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: heroTag,
                child: CircleAvatar(
                  backgroundColor: color.withAlpha(40),
                  child: Icon(categoryIcon(a.category), color: color),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          a.category,
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        Text(a.date, style: text.labelSmall),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      a.title,
                      style: text.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      a.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
