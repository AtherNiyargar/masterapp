import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:masterapp/pages/about_page.dart';
import 'package:masterapp/pages/add_customer.dart';
import 'package:masterapp/pages/add_record.dart';
import 'package:masterapp/pages/create_account_page.dart';
import 'package:masterapp/pages/create_account_sub_page.dart';
import 'package:masterapp/pages/login_page.dart';
import 'package:masterapp/pages/consumer_page.dart';
import 'package:masterapp/pages/control_panel.dart';
import 'package:masterapp/pages/splash_screen.dart';
import 'package:masterapp/pages/view_records.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabaseClient = Supabase.instance.client;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    authOptions: FlutterAuthClientOptions(authFlowType: .pkce),
    url: "https://yecxquxjvinlwjgjvisp.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InllY3hxdXhqdmlubHdqZ2p2aXNwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQwNzQwODYsImV4cCI6MjA3OTY1MDA4Nn0.TD8IVMam9l9nHk5DDSYPG6QYy4EWRwmGlVBkwqinwxQ",
  );
  runApp(
    DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        ColorScheme lightColorScheme =
            lightDynamic ??
            ColorScheme.fromSeed(
              seedColor: Color(0xFF6750A4),
              brightness: .light,
            );
        ColorScheme darkColorScheme =
            darkDynamic ??
            ColorScheme.fromSeed(
              seedColor: Color(0xFF6750A4),
              brightness: .dark,
            );

        return MaterialApp(
          theme: ThemeData(
            colorScheme: lightColorScheme,
            useMaterial3: true,
            cardTheme: CardThemeData(color: lightColorScheme.primaryContainer),
            textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 18)),
          ),
          darkTheme: ThemeData(
            colorScheme: darkColorScheme,
            useMaterial3: true,
            cardTheme: CardThemeData(color: darkColorScheme.primaryContainer),
            textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 18)),
          ),

          initialRoute: '/',
          routes: {
            '/': (context) => const SplashScreen(),
            "/AddRecord": (context) => const AddRecord(),
            "/ViewRecords": (context) => const ViewRecords(customerDetail: {},),
            '/AddCustomer': (context) => const AddCustomer(),
            '/CreateAccountSubPage': (context) => const CreateAccountSubPage(),
            '/AboutPage': (context) => const AboutPage(),
            '/ConsumerPage': (context) => const ConsumerPage(),
            '/CreateAccountPage': (context) => const CreateAccountPage(),
            "/MasterPage": (context) => const ControlPanel(),
            "/LoginPage": (context) => const LoginPage(),
          },
        );
      },
    ),
  );
}
