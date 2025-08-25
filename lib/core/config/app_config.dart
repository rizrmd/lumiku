class AppConfig {
  static const String appName = 'Lumiku';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const String baseUrl = 'https://api.lumiku.com';
  static const String apiVersion = 'v1';
  
  // Emergency Configuration
  static const String emergencyHotline = '505';
  static const String emergencyMessage = 'Bantuan darurat untuk masalah parenting';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String favoritesKey = 'favorites';
  static const String onboardingKey = 'onboarding_completed';
  
  // Feature Flags
  static const bool enableAIGuidance = true;
  static const bool enableEmergencyFeature = true;
  static const bool enableOfflineMode = true;
  
  // UI Configuration
  static const int scenariosPerPage = 20;
  static const int maxFavorites = 100;
  static const Duration searchDebounceDelay = Duration(milliseconds: 500);
}