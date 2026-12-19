import 'package:flutter/material.dart';

void main() => runApp(const PartyLiveApp());

const purple = Color(0xFF8B5CF6);
const bg = Color(0xFF100B1B);
const panel = Color(0xFF211632);

class PartyLiveApp extends StatelessWidget {
  const PartyLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PARTY LIVE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final phone = TextEditingController();

  @override
  void dispose() {
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.headphones_rounded, size: 76, color: purple),
                const SizedBox(height: 14),
                const Text('PARTY LIVE',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                        letterSpacing: 2, color: Colors.white)),
                const SizedBox(height: 8),
                const Text('Chat • Voice • Friends',
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 38),
                TextField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Mobile number',
                    prefixIcon: const Icon(Icons.phone_android),
                    filled: true,
                    fillColor: panel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(
                        'Demo only: connect Firebase Phone Auth to send a real OTP.')),
                    ),
                    child: const Text('CONTINUE'),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Demo preview — OTP is not connected yet.',
                    style: TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
