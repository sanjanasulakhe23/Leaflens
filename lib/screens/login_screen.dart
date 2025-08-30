import 'package:flutter/material.dart';
import '../services/sqlite_service.dart';
import '../models/user.dart';
import '../main.dart';
import 'dart:math' as math;

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String _selectedLanguage = 'en';
  bool _isLogin = true;
  String? _error;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final service = SQLiteService();
    if (_isLogin) {
      final user = await service.loginUser(username, password);
      if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainPage(username: user.username)),
        );
      } else {
        setState(() => _error = 'Invalid username or password');
      }
    } else {
      final user = User(username: username, password: password, language: _selectedLanguage);
      try {
        await service.registerUser(user);
        setState(() => _isLogin = true);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration successful! Please log in.')));
      } catch (e) {
        setState(() => _error = 'Username already exists');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF234823),
        elevation: 0,
        title: Text(_isLogin ? 'Login' : 'Sign Up', style: const TextStyle(color: Color(0xFFF9CF5D), fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: 1.2)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFFF9CF5D)),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 12),
                _AnimatedLeaf(),
                const SizedBox(height: 8),
                Text(
                  'LeafLens',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF234823),
                    letterSpacing: 2,
                    fontFamily: 'Montserrat',
                    shadows: [
                      Shadow(
                        color: Color(0xFF234823).withOpacity(0.15),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isLogin ? 'Welcome back! Please login to continue.' : 'Create a new account',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF234823),
                    fontFamily: 'Montserrat',
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _usernameController,
                  style: const TextStyle(color: Color(0xFF234823), fontWeight: FontWeight.w600, fontFamily: 'Montserrat'),
                  decoration: InputDecoration(
                    labelText: 'Username',
                    labelStyle: const TextStyle(color: Color(0xFF234823), fontFamily: 'Montserrat'),
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFF234823), width: 1.2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFF9CF5D), width: 2),
                    ),
                  ),
                  validator: (v) => v == null || v.isEmpty ? 'Enter username' : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _passwordController,
                  style: const TextStyle(color: Color(0xFF234823), fontWeight: FontWeight.w600, fontFamily: 'Montserrat'),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    labelStyle: const TextStyle(color: Color(0xFF234823), fontFamily: 'Montserrat'),
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFF234823), width: 1.2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFF9CF5D), width: 2),
                    ),
                  ),
                  obscureText: true,
                  validator: (v) => v == null || v.isEmpty ? 'Enter password' : null,
                ),
                if (!_isLogin) ...[
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    value: _selectedLanguage,
                    items: const [
                      DropdownMenuItem(value: 'en', child: Text('English', style: TextStyle(fontFamily: 'Montserrat'))),
                      DropdownMenuItem(value: 'hi', child: Text('Hindi', style: TextStyle(fontFamily: 'Montserrat'))),
                      DropdownMenuItem(value: 'mr', child: Text('Marathi', style: TextStyle(fontFamily: 'Montserrat'))),
                    ],
                    onChanged: (v) => setState(() => _selectedLanguage = v ?? 'en'),
                    decoration: InputDecoration(
                      labelText: 'Language',
                      labelStyle: const TextStyle(color: Color(0xFF234823), fontFamily: 'Montserrat'),
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFF234823), width: 1.2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFF9CF5D), width: 2),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                if (_error != null) ...[
                  Text(_error!, style: const TextStyle(color: Colors.red, fontFamily: 'Montserrat', fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF234823),
                      foregroundColor: const Color(0xFFF9CF5D),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Montserrat'),
                      elevation: 4,
                    ),
                    child: Text(_isLogin ? 'Login' : 'Sign Up'),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() {
                    _isLogin = !_isLogin;
                    _error = null;
                  }),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF234823),
                    textStyle: const TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w600),
                  ),
                  child: Text(_isLogin ? 'Create an account' : 'Have an account? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedLeaf extends StatefulWidget {
  const _AnimatedLeaf({Key? key}) : super(key: key);

  @override
  State<_AnimatedLeaf> createState() => _AnimatedLeafState();
}

class _AnimatedLeafState extends State<_AnimatedLeaf> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // Use sine wave for smooth, organic motion
        final double t = _controller.value * 2 * math.pi;
        final double floatY = math.sin(t) * 14; // gentle up/down
        final double sway = math.sin(t + 1) * 0.10; // gentle left/right rotation
        final double scale = 0.97 + 0.06 * math.sin(t + 2); // gentle breathing
        return Transform.translate(
          offset: Offset(0, floatY),
          child: Transform.rotate(
            angle: sway,
            child: Transform.scale(
              scale: scale,
              child: child,
            ),
          ),
        );
      },
      child: Image.asset(
        'assets/images/leaf.png',
        height: 80,
        width: 80,
      ),
    );
  }
} 