import 'package:flutter/material.dart';
import 'package:masterapp/backend/create_account_system.dart';
import 'package:masterapp/backend/custom_exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();

    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Padding(
        padding: const EdgeInsets.all(15),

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
                  label: Text("Enter phone"),

                  icon: Icon(Icons.phone_rounded),
                  constraints: BoxConstraints(maxWidth: 750),
                ),
              ),
              FilledButton.tonal(
                onPressed: () async {
                  final phone = _phoneController.text.trim();
                  try {
                    if (phone.length != 10 || phone.isEmpty) {
                      throw CustomException("कृपया सही फ़ोन नंबर लिखे");
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        duration: Duration(seconds: 1),
                        content: Text("Please wait"),
                      ),
                    );
                    if (await checkIfUserPermitted(phone)) {
                      if (!context.mounted) return;
                      Navigator.pushNamed(
                        context,
                        '/CreateAccountSubPage',
                        arguments: _phoneController.text,
                      );
                    }
                  } on PostgrestException {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("You don't have permission"),
                      ),
                    );
                  } on CustomException catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.message)));
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Error occured")),
                    );
                  }
                },
                child: const Text("Create"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    "/LoginPage",
                    (route) => false,
                  );
                },
                child: const Text(
                  "Already have account?\nLogin here",
                  textAlign: .center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
