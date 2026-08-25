import 'dart:async' show StreamSubscription;
import 'package:flutter/material.dart';
import 'package:masterapp/backend/login_system.dart';
import 'package:masterapp/main.dart' show supabaseClient;
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  late final StreamSubscription<AuthState> _authStreamSubscription;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
    _authStreamSubscription = supabaseClient.auth.onAuthStateChange.listen((
      event,
    ) {
      if (event.session != null && mounted) {
        Navigator.of(context).popAndPushNamed('/');
      }
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _authStreamSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 12,
            children: [
              TextFormField(
                controller: _phoneController,
                maxLength: 10,

                keyboardType: .number,
                decoration: const InputDecoration(
                  prefixText: "+91 ",
                  icon: Icon(Icons.phone_rounded),
                  label: Text("Enter phone"),
                  constraints: BoxConstraints(maxWidth: 1000),
                ),
              ),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                enableSuggestions: false,
                decoration: const InputDecoration(
                  icon: Icon(Icons.password_rounded),
                  label: Text("Enter password"),
                  constraints: BoxConstraints(maxWidth: 1000),
                ),
              ),
              FilledButton.tonal(
                onPressed: () async {
                  final String phone = _phoneController.value.text.trim();
                  final String password = _passwordController.text.trim();
                  try {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        duration: Duration(seconds: 1),
                        content: Text("Please wait"),
                      ),
                    );
                    await loginUser(phone, password);
                  } on AuthApiException catch (e) {
                    if (!context.mounted) return;
                    switch (e.code) {
                      case "invalid_credentials":
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Invalid number or password"),
                          ),
                        );
                        break;
                      default:
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(e.code!)));
                    }
                  } on AuthRetryableFetchException {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Internet problem")),
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString())),
                      // SnackBar(content: Text("Please enter a valid gmail")),
                    );
                  }
                },
                child: const Text("Login"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    "/CreateAccountPage",
                    (route) => false,
                  );
                },
                child: Text("Create a new account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
