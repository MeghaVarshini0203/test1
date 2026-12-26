import 'package:material_ui/material_ui.dart';

import '../../widgets/illustrations/cashora_illustrations.dart';

class ContentSection {
  const ContentSection({
    required this.id,
    required this.heading,
    required this.body,
    this.example,
    this.warning,
  });

  final String id;
  final String heading;
  final String body;
  final String? example;
  final String? warning;
}

class ContentItem {
  const ContentItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.icon,
    required this.illustration,
    required this.sections,
    required this.tips,
  });

  final String id;
  final String title;
  final String summary;
  final String category;
  final IconData icon;
  final CashoraIllustrationType illustration;
  final List<ContentSection> sections;
  final List<String> tips;
}
