import 'package:flutter/material.dart';
import 'package:masterapp/main.dart' show supabaseClient;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future _redirectToAPage() async {
    await Future.delayed(Duration.zero);
    final session = supabaseClient.auth.currentSession;
    if (!mounted) return;
    if (session != null) {
      if (session.user.phone == "9024779695" || session.user.phone == "7389295036") {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/MasterPage',
          (route) => false,
        );
      } else {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/ConsumerPage', (route) => false);
      }
    } else {
      Navigator.of(context).pushReplacementNamed('/LoginPage');
    }
  }

  @override
  void initState() {
    super.initState();
    _redirectToAPage();
  }

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
