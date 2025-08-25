import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? profileImageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPremium;
  final List<String> favoriteScenarios;
  final UserPreferences preferences;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImageUrl,
    required this.createdAt,
    required this.updatedAt,
    this.isPremium = false,
    this.favoriteScenarios = const [],
    required this.preferences,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPremium,
    List<String>? favoriteScenarios,
    UserPreferences? preferences,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPremium: isPremium ?? this.isPremium,
      favoriteScenarios: favoriteScenarios ?? this.favoriteScenarios,
      preferences: preferences ?? this.preferences,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        profileImageUrl,
        createdAt,
        updatedAt,
        isPremium,
        favoriteScenarios,
        preferences,
      ];
}

@JsonSerializable()
class UserPreferences extends Equatable {
  final bool enableNotifications;
  final bool enableEmergencyFeatures;
  final String preferredLanguage;
  final List<String> interestedAgeGroups;

  const UserPreferences({
    this.enableNotifications = true,
    this.enableEmergencyFeatures = true,
    this.preferredLanguage = 'id',
    this.interestedAgeGroups = const [],
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) => 
      _$UserPreferencesFromJson(json);
  Map<String, dynamic> toJson() => _$UserPreferencesToJson(this);

  UserPreferences copyWith({
    bool? enableNotifications,
    bool? enableEmergencyFeatures,
    String? preferredLanguage,
    List<String>? interestedAgeGroups,
  }) {
    return UserPreferences(
      enableNotifications: enableNotifications ?? this.enableNotifications,
      enableEmergencyFeatures: enableEmergencyFeatures ?? this.enableEmergencyFeatures,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      interestedAgeGroups: interestedAgeGroups ?? this.interestedAgeGroups,
    );
  }

  @override
  List<Object?> get props => [
        enableNotifications,
        enableEmergencyFeatures,
        preferredLanguage,
        interestedAgeGroups,
      ];
}