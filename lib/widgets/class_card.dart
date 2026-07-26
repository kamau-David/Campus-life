import 'package:flutter/material.dart';

import '../models/models.dart';

class ClassCard extends StatelessWidget {
  const ClassCard(this.session, {super.key});

  final ClassSession session;

  static const _colors = [
    Colors.teal,
    Colors.indigo,
    Colors.deepOrange,
    Colors.purple,
    Colors.blue,
    Colors.pink,
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final seed = session.code.codeUnits.fold(0, (a, b) => a + b);
    final color = _colors[seed % _colors.length];
    final lecturerInitial = session.lecturer.split(' ').last[0];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 6, color: color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withAlpha(35),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            session.code,
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.schedule, size: 16),
                        const SizedBox(width: 4),
                        Text('${session.start} - ${session.end}',
                            style: text.labelLarge),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      session.name,
                      style: text.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 16),
                        const SizedBox(width: 4),
                        Text(session.venue, style: text.bodySmall),
                        const SizedBox(width: 16),
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: color.withAlpha(35),
                          child: Text(
                            lecturerInitial,
                            style: TextStyle(fontSize: 11, color: color),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            session.lecturer,
                            style: text.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
