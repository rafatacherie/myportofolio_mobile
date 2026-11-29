import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(project.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (project.projectImageUrl.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Image.network(
                  project.projectImageUrl,
                  webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                  errorBuilder: (context, error, stackTrace) =>
                      const Text('Failed to load project image.'),
                ),
              ),
            _DetailField(label: 'ID', value: project.id ?? '-'),
            _DetailField(label: 'Title', value: project.title),
            _DetailField(label: 'Tech stack', value: project.techStack),
            _DetailField(label: 'Description', value: project.description),
            _DetailField(label: 'Link', value: project.projectUrl),
            _DetailField(label: 'Star count', value: '${project.starCount}'),
            _DetailField(
              label: 'Starred by current user',
              value: '${project.isStarred}',
            ),
            _DetailField(
              label: 'Starred by names',
              value: project.starredByNames.isEmpty
                  ? '-'
                  : project.starredByNames,
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailField extends StatelessWidget {
  const _DetailField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text('$label: $value'),
  );
}
