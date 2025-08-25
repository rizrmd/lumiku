// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scenario.dart';

// Temporary stub for generated code
Scenario _$ScenarioFromJson(Map<String, dynamic> json) => Scenario(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      content: json['content'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      ageCategory: AgeCategory.values.firstWhere(
        (e) => e.toString() == 'AgeCategory.${json['ageCategory']}',
        orElse: () => AgeCategory.oneToTwo,
      ),
      emotionalIntensity: EmotionalIntensity.values.firstWhere(
        (e) => e.toString() == 'EmotionalIntensity.${json['emotionalIntensity']}',
        orElse: () => EmotionalIntensity.low,
      ),
      quickSolution: json['quickSolution'] as String,
      detailedSteps: (json['detailedSteps'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      avoidActions: (json['avoidActions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      imageUrl: json['imageUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isPremium: json['isPremium'] as bool? ?? false,
    );

Map<String, dynamic> _$ScenarioToJson(Scenario instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'content': instance.content,
      'tags': instance.tags,
      'ageCategory': instance.ageCategory.toString().split('.').last,
      'emotionalIntensity': instance.emotionalIntensity.toString().split('.').last,
      'quickSolution': instance.quickSolution,
      'detailedSteps': instance.detailedSteps,
      'avoidActions': instance.avoidActions,
      'imageUrl': instance.imageUrl,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isPremium': instance.isPremium,
    };