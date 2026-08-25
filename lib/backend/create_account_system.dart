import 'package:masterapp/main.dart' show supabaseClient;

Future<bool> checkIfUserPermitted(String phone) async {
  final temp = await supabaseClient
      .from("accounts")
      .select("phone")
      .eq("phone", phone)
      .single();
  return temp["phone"] == phone;
}

Future createAccount(String phone, String password) async {
  await supabaseClient.auth.signUp(phone: phone, password: password);
}
