class AppConstants {
  // Navigation Routes
  static const String loginRoute = '/login';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double cardElevation = 2.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Storage Keys
  static const String userKey = 'user';
  static const String favoritesKey = 'favorites';
  static const String viewModeKey = 'view_mode';
  
  // View Modes
  static const String gridView = 'grid';
  static const String listView = 'list';
}
