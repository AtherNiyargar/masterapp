import 'package:masterapp/main.dart' show supabaseClient ;

Future loginUser(String phone, String password) async {
  await supabaseClient.auth.signInWithPassword(
    phone: phone,
    password: password,
  );
}
