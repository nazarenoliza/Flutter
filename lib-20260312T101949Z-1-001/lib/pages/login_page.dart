import 'package:flutter/material.dart';

enum UserRole { student, teacher, admin }

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  UserRole _selectedRole = UserRole.student;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoggingIn = false;

  String get _roleLabel {
    switch (_selectedRole) {
      case UserRole.student:
        return 'Student';
      case UserRole.teacher:
        return 'Teacher';
      case UserRole.admin:
        return 'Admin';
    }
  }

  String get _loginButtonText => 'Login as $_roleLabel';

  bool _checkCredentials() {
    final u = _usernameController.text.trim();
    final p = _passwordController.text.trim();

    switch (_selectedRole) {
      case UserRole.student:
        return u == 'student' && p == 'student123';
      case UserRole.teacher:
        return u == 'teacher' && p == 'teacher123';
      case UserRole.admin:
        return u == 'admin' && p == 'admin123';
    }
  }

  Future<void> _handleLogin() async {
    setState(() => _isLoggingIn = true);
    await Future.delayed(const Duration(milliseconds: 500));

    final ok = _checkCredentials();
    if (!ok) {
      setState(() => _isLoggingIn = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid username or password.')),
      );
      return;
    }

    // Navigate based on selected role (OPTION C)
    String route;
    switch (_selectedRole) {
      case UserRole.student:
        route = '/evaluation';
        break;
      case UserRole.teacher:
      case UserRole.admin:
        route = '/reporting';
        break;
    }

    setState(() => _isLoggingIn = false);
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Purple gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF9C27B0),
                  Color(0xFF6A1B9A),
                  Color(0xFF4A148C),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Center login card
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 10,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.school,
                          size: 80,
                          color: Color(0xFF7B1FA2),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Student Teacher Evaluation System',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Role selector
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: const Color(0xFFF1F1F5),
                          ),
                          child: Row(
                            children: [
                              _RoleSegment(
                                label: 'Student',
                                selected: _selectedRole == UserRole.student,
                                onTap: () => setState(() =>
                                    _selectedRole = UserRole.student),
                              ),
                              _RoleSegment(
                                label: 'Teacher',
                                selected: _selectedRole == UserRole.teacher,
                                onTap: () => setState(() =>
                                    _selectedRole = UserRole.teacher),
                              ),
                              _RoleSegment(
                                label: 'Admin',
                                selected: _selectedRole == UserRole.admin,
                                onTap: () =>
                                    setState(() => _selectedRole = UserRole.admin),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Username
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Username',
                            style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[800],
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _usernameController,
                          decoration: InputDecoration(
                            hintText: 'Enter your username',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Password
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Password',
                            style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[800],
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Login button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed:
                                _isLoggingIn ? null : _handleLogin,
                            style: ElevatedButton.styleFrom(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              backgroundColor: const Color(0xFF8E24AA),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: _isLoggingIn
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor:
                                          AlwaysStoppedAnimation<Color>(
                                              Colors.white),
                                    ),
                                  )
                                : Text(
                                    _loginButtonText,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 16),
                        const Text(
                          'Demo Accounts:\n'
                          'Student → student / student123\n'
                          'Teacher → teacher / teacher123\n'
                          'Admin → admin / admin123',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleSegment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RoleSegment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: selected ? Colors.white : Colors.transparent,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: selected ? Colors.deepPurple : Colors.grey[700],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
