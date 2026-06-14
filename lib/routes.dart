import 'package:flutter/material.dart';
import 'features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'features/auth/presentation/screens/forgot_password_screen.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/register_screen.dart';
import 'features/breakdown/presentation/screens/report_breakdown_screen.dart';
import 'features/dashboard/presentation/screens/home_screen.dart';
import 'features/emergency/presentation/screens/emergency_screen.dart';
import 'features/map/presentation/screens/map_screen.dart';
import 'features/profile/presentation/screens/profile_screen.dart';
import 'features/settings/presentation/screens/settings_screen.dart';
import 'features/tracking/presentation/screens/tracking_screen.dart';
import 'features/troubleshooting/presentation/screens/troubleshooting_screen.dart';
import 'features/auth/presentation/screens/splash_screen.dart';
import 'features/auth/presentation/screens/onboarding_screen.dart';

class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const map = '/map';
  static const emergency = '/emergency';
  static const reportBreakdown = '/report-breakdown';
  static const tracking = '/tracking';
  static const troubleshooting = '/troubleshooting';
  static const profile = '/profile';
  static const settings = '/settings';
  static const adminDashboard = '/admin-dashboard';

  static final routes = <String, WidgetBuilder>{
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),
    home: (_) => const HomeScreen(),
    map: (_) => const MapScreen(),
    emergency: (_) => const EmergencyScreen(),
    reportBreakdown: (_) => const ReportBreakdownScreen(),
    tracking: (_) => const TrackingScreen(),
    troubleshooting: (_) => const TroubleshootingScreen(),
    profile: (_) => const ProfileScreen(),
    settings: (_) => const SettingsScreen(),
    adminDashboard: (_) => const AdminDashboardScreen(),
  };
}
