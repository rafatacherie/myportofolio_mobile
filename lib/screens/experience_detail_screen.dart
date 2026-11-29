import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final fields = <(String, String)>[
      ('ID', '${experience.id ?? '-'}'),
      ('Title', experience.title),
      ('Role', experience.role),
      ('Description', experience.description),
      ('Category', experience.category),
      ('Category display', experience.categoryDisplay),
      ('Thumbnail', experience.thumbnail),
      ('Started at', experience.startedAt),
      (
        'Ended at',
        experience.endedAt == null || experience.endedAt!.isEmpty
            ? 'Ongoing'
            : experience.endedAt!,
      ),
      ('Period', experience.periodLabel),
      ('Ongoing', '${experience.isOngoing}'),
      ('Star count', '${experience.starCount}'),
      ('Starred by current user', '${experience.isStarred}'),
      ('Starred by names', experience.starredByNames),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (label, value) in fields) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text('$label: $value'),
            ),
          ],
        ],
      ),
    );
  }
}
