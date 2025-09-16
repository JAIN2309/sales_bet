class AppConfig {
  static const String appName = 'Sales Bets';
  static const String appVersion = '1.0.0';
  
  // Firebase Configuration
  static const String firebaseProjectId = 'sales-bets-app';
  
  // Agora Configuration (for live streaming)
  static const String agoraAppId = 'YOUR_AGORA_APP_ID';
  static const String agoraToken='';
  // API Endpoints
  static const String baseUrl = 'https://api.salesbets.com';
  
  // App Constants
  static const int initialCredits = 1000;
  static const int dailyBonusCredits = 100;
  static const int maxBetAmount = 500;
  static const int minBetAmount = 10;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // Pagination
  static const int pageSize = 20;
  
  // Cache Duration
  static const Duration cacheExpiry = Duration(hours: 1);
}
