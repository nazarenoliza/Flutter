import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/authentication_page.dart';
import 'pages/evaluation_management_page.dart';
import 'pages/computation_reporting_page.dart';
import 'pages/notification_page.dart';

void main() {
  runApp(const Sia2App());
}

class Sia2App extends StatelessWidget {
  const Sia2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student–Teacher Evaluation System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/': (context) => const HomePage(),                 // dashboard
        '/auth': (context) => const AuthenticationPage(),
        '/evaluation': (context) => const EvaluationManagementPage(),
        '/reporting': (context) => const ComputationReportingPage(),
        '/notifications': (context) => const NotificationPage(),
      },
    );
  }
}
