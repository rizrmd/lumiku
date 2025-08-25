import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'scenario.g.dart';

@JsonSerializable()
class Scenario extends Equatable {
  final String id;
  final String title;
  final String description;
  final String content;
  final List<String> tags;
  final AgeCategory ageCategory;
  final EmotionalIntensity emotionalIntensity;
  final String quickSolution;
  final List<String> detailedSteps;
  final List<String> avoidActions;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPremium;

  const Scenario({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.tags,
    required this.ageCategory,
    required this.emotionalIntensity,
    required this.quickSolution,
    required this.detailedSteps,
    required this.avoidActions,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    this.isPremium = false,
  });

  factory Scenario.fromJson(Map<String, dynamic> json) => _$ScenarioFromJson(json);
  Map<String, dynamic> toJson() => _$ScenarioToJson(this);

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        content,
        tags,
        ageCategory,
        emotionalIntensity,
        quickSolution,
        detailedSteps,
        avoidActions,
        imageUrl,
        createdAt,
        updatedAt,
        isPremium,
      ];
}

@JsonEnum()
enum AgeCategory {
  @JsonValue('1-2_tahun')
  oneToTwo,
  @JsonValue('2-3_tahun')
  twoToThree,
  @JsonValue('4+_tahun')
  fourPlus,
}

@JsonEnum()
enum EmotionalIntensity {
  @JsonValue('rendah')
  low,
  @JsonValue('sedang')
  medium,
  @JsonValue('tinggi')
  high,
}

extension AgeCategoryExtension on AgeCategory {
  String get displayName {
    switch (this) {
      case AgeCategory.oneToTwo:
        return '1-2 Tahun';
      case AgeCategory.twoToThree:
        return '2-3 Tahun';
      case AgeCategory.fourPlus:
        return '4+ Tahun';
    }
  }

  String get colorHex {
    switch (this) {
      case AgeCategory.oneToTwo:
        return '#FFF9C4';
      case AgeCategory.twoToThree:
        return '#FFE0B2';
      case AgeCategory.fourPlus:
        return '#E1F5FE';
    }
  }
}

extension EmotionalIntensityExtension on EmotionalIntensity {
  String get displayName {
    switch (this) {
      case EmotionalIntensity.low:
        return 'Perilaku';
      case EmotionalIntensity.medium:
        return 'Emosi Sedang';
      case EmotionalIntensity.high:
        return 'Emosi Tinggi';
    }
  }

  String get colorHex {
    switch (this) {
      case EmotionalIntensity.low:
        return '#E8F5E8';
      case EmotionalIntensity.medium:
        return '#FFF3E0';
      case EmotionalIntensity.high:
        return '#FFCDD2';
    }
  }
}