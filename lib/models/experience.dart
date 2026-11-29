import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Experience entry returned by the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.role,
    required this.description,
    required this.category,
    required this.startedAt,
    this.endedAt,
    this.id,
    this.categoryDisplay = '',
    this.thumbnail = '',
    this.periodLabel = '',
    this.isOngoing = false,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final Object? id;
  final String title;
  final String role;
  final String description;
  final String category;
  final String startedAt;

  @JsonKey(defaultValue: null)
  final String? endedAt;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryDisplay;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String thumbnail;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String periodLabel;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isOngoing;

  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
