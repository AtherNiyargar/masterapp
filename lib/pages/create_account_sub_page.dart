import 'package:flutter/material.dart';
import 'package:masterapp/backend/create_account_system.dart';
import 'package:masterapp/backend/custom_exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateAccountSubPage extends StatefulWidget {
  const CreateAccountSubPage({super.key});

  @override
  State<CreateAccountSubPage> createState() => _CreateAccountSubPageState();
}

class _CreateAccountSubPageState extends State<CreateAccountSubPage> {
  late final TextEditingController _passwordController;
  late final TextEditingController _passwordController2;
  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _passwordController2 = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _passwordController2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phoneValue = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 12,
            children: [
              TextFormField(
                enabled: false,
                initialValue: phoneValue,
                decoration: const InputDecoration(
                  icon: Icon(Icons.phone),
                  constraints: BoxConstraints(maxWidth: 750),
                ),
              ),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  label: Text("Password"),
                  icon: Icon(Icons.password_rounded),
                  constraints: BoxConstraints(maxWidth: 750),
                ),
              ),
              TextFormField(
                controller: _passwordController2,
                decoration: const InputDecoration(
                  label: Text("Confirm Password"),
                  icon: Icon(Icons.password_rounded),
                  constraints: BoxConstraints(maxWidth: 750),
                ),
              ),
              IconButton.filledTonal(
                onPressed: () async {
                  final p1 = _passwordController.text;
                  final p2 = _passwordController2.text;
                  try {
                    if (p1 != p2) {
                      throw CustomException("पासवर्ड मैच नहीं हुआ");
                    }
                    if (p1.length < 6) {
                      throw CustomException(
                        "पासवर्ड में 5 अक्षरों से ज्यादा होना चाहिए",
                      );
                    }
                    await createAccount(phoneValue, p1);
                    if (!context.mounted) return;
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      "/",
                      (route) => false,
                    );
                  } on CustomException catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.message)));
                  } on AuthApiException catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.message)));
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                icon: const Text("Create Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
