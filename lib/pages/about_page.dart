import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.arrow_back),
                ),
              ],
            ),
          ),
          Center(
            child: Column(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,

              children: [
                const Text("Developed by"),
                const Text("Ather Niyargar", style: TextStyle(fontSize: 35), ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: () {
                    launchUrl(Uri.parse("https://t.me/AtherNiyargar"));
                  },
                  label: const Text("Message"),
                  icon: const Icon(Icons.message),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
