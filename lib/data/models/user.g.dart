// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// Temporary stub for generated code
User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      profileImageUrl: json['profileImageUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isPremium: json['isPremium'] as bool? ?? false,
      favoriteScenarios: (json['favoriteScenarios'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      preferences: json['preferences'] != null
          ? UserPreferences.fromJson(json['preferences'] as Map<String, dynamic>)
          : const UserPreferences(),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'profileImageUrl': instance.profileImageUrl,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isPremium': instance.isPremium,
      'favoriteScenarios': instance.favoriteScenarios,
      'preferences': instance.preferences.toJson(),
    };

UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    UserPreferences(
      enableNotifications: json['enableNotifications'] as bool? ?? true,
      enableEmergencyFeatures: json['enableEmergencyFeatures'] as bool? ?? true,
      preferredLanguage: json['preferredLanguage'] as String? ?? 'id',
      interestedAgeGroups: (json['interestedAgeGroups'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$UserPreferencesToJson(UserPreferences instance) =>
    <String, dynamic>{
      'enableNotifications': instance.enableNotifications,
      'enableEmergencyFeatures': instance.enableEmergencyFeatures,
      'preferredLanguage': instance.preferredLanguage,
      'interestedAgeGroups': instance.interestedAgeGroups,
    };