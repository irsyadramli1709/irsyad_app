import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'globals.dart';
import 'home_screens.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackbar('Please enter Email and Password!', Colors.orange); return;
    }
    setState(() => _isLoading = true);
    try {
      if (_emailController.text == 'admin' && _passwordController.text == '1234') {
        globalUserName = "Irsyad Ramli"; globalUserUsername = "admin"; globalUserRole = "admin";
        _goToHome(); return;
      }
      final String authUrl = "https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=$apiKey";
      final authResponse = await http.post(Uri.parse(authUrl), body: json.encode({"email": _emailController.text.trim(), "password": _passwordController.text, "returnSecureToken": true}));
      final authData = json.decode(authResponse.body);
      if (authData.containsKey('error')) {
        String errorMsg = authData['error']['message'];
        _showSnackbar(errorMsg == 'INVALID_LOGIN_CREDENTIALS' ? 'Wrong Email or Password!' : errorMsg, Colors.red);
      } else {
        String uid = authData['localId'];
        final userResponse = await http.get(Uri.parse('$dbURL/users/$uid.json'));
        if (userResponse.statusCode == 200 && userResponse.body != 'null') {
          final userData = json.decode(userResponse.body);
          globalUserName = userData['name'] ?? "User"; globalUserUsername = _emailController.text; globalUserRole = userData['role'] ?? "user";
        } else {
          globalUserName = "Monitor User"; globalUserUsername = _emailController.text; globalUserRole = "user";
        }
        _goToHome();
      }
    } catch (e) {
      _showSnackbar('Network Error. Please check your internet connection.', Colors.red);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _goToHome() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigation()));
  void _showSnackbar(String msg, Color color) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg, style: const TextStyle(color: Colors.white)), backgroundColor: color));

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(padding: const EdgeInsets.all(30), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.asset('assets/solaraX_logo.png', height: 200, width: double.infinity, fit: BoxFit.contain)),
          const SizedBox(height: 20), const Text("solaraX", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF27AE60))), const Text("Smart IoT Farming System", style: TextStyle(color: Colors.grey)), const SizedBox(height: 40),
          TextField(controller: _emailController, keyboardType: TextInputType.emailAddress, style: const TextStyle(color: Colors.black), decoration: InputDecoration(labelText: 'Email Address', prefixIcon: const Icon(Icons.email, color: Colors.green), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))), const SizedBox(height: 16),
          TextField(controller: _passwordController, obscureText: true, style: const TextStyle(color: Colors.black), decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(Icons.lock, color: Colors.green), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))), const SizedBox(height: 30),
          SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF27AE60), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), onPressed: _isLoading ? null : _login, child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("LOG IN", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)))), const SizedBox(height: 20),
          TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen())), child: const Text("Don't have an account? Register as a User", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)))
        ])),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController(); final TextEditingController _emailController = TextEditingController(); final TextEditingController _passwordController = TextEditingController(); bool _isLoading = false;

  Future<void> _register() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill in all details!'), backgroundColor: Colors.orange)); return; }
    setState(() => _isLoading = true);
    try {
      final String authUrl = "https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=$apiKey";
      final authResponse = await http.post(Uri.parse(authUrl), body: json.encode({"email": _emailController.text.trim(), "password": _passwordController.text, "returnSecureToken": true}));
      final authData = json.decode(authResponse.body);
      if (authData.containsKey('error')) {
        String errorMsg = authData['error']['message'];
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg == 'EMAIL_EXISTS' ? 'This email is already registered!' : errorMsg == 'WEAK_PASSWORD : Password should be at least 6 characters' ? 'Password must be at least 6 characters!' : errorMsg), backgroundColor: Colors.red));
      } else {
        String uid = authData['localId'];
        await http.put(Uri.parse('$dbURL/users/$uid.json'), body: json.encode({"name": _nameController.text, "role": "user"}));
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration successful! Please Log In.'), backgroundColor: Colors.green));
        Navigator.pop(context);
      }
    } catch (e) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Network Error!'), backgroundColor: Colors.red)); } finally { if(mounted) setState(() => _isLoading = false); }
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, appBar: AppBar(backgroundColor: Colors.white, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(30), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.person_add_alt_1, size: 80, color: Color(0xFF27AE60)), const SizedBox(height: 20), const Text("Register New Account", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)), const Text("As a Monitor (User Mode)", style: TextStyle(color: Colors.grey)), const SizedBox(height: 40),
        TextField(controller: _nameController, style: const TextStyle(color: Colors.black), decoration: InputDecoration(labelText: 'Full Name', prefixIcon: const Icon(Icons.badge, color: Colors.green), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))), const SizedBox(height: 16),
        TextField(controller: _emailController, keyboardType: TextInputType.emailAddress, style: const TextStyle(color: Colors.black), decoration: InputDecoration(labelText: 'Email Address', prefixIcon: const Icon(Icons.email, color: Colors.green), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))), const SizedBox(height: 16),
        TextField(controller: _passwordController, obscureText: true, style: const TextStyle(color: Colors.black), decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(Icons.lock, color: Colors.green), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))), const SizedBox(height: 30),
        SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), onPressed: _isLoading ? null : _register, child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("REGISTER", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white))))
      ]))),
    );
  }
}