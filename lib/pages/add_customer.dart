import 'package:flutter/material.dart';
import 'package:masterapp/backend/add_customer_system.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:http/http.dart' show ClientException;

class AddCustomer extends StatefulWidget {
  const AddCustomer({super.key});

  @override
  State<AddCustomer> createState() => _AddCustomerState();
}

class _AddCustomerState extends State<AddCustomer> {
  late final TextEditingController nameController;
  late final TextEditingController phoneController;

  final _formKey = GlobalKey<FormState>();

  bool buttonEnabled = true;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    phoneController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: .center,
            spacing: 20,
            children: [
              TextFormField(
                controller: nameController,

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "कृपया ग्राहक का नाम लिखे";
                  }
                  return null;
                },

                decoration: const InputDecoration(
                  border: OutlineInputBorder(),

                  labelText: "नाम",
                ),
              ),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "कृपया ग्राहक का नंबर लिखे";
                  }
                  if (value.length != 10) {
                    return "यह नंबर सही नही है";
                  }
                  return null;
                },
                keyboardType: TextInputType.phone,
                maxLength: 10,
                controller: phoneController,
                style: const TextStyle(letterSpacing: 2),

                decoration: const InputDecoration(
                  prefixText: "+91 ",
                  border: OutlineInputBorder(),
                  labelText: "मोबाइल नंबर",
                ),
              ),
              FilledButton(
                onPressed: buttonEnabled
                    ? () async {
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            buttonEnabled = false;
                          });
                          final String name = nameController.text.trim();
                          final String phone = phoneController.text.trim();
                          try {
                            await addCustomerInDB(name, phone);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("ग्राहक जोड़ दिया गया है"),
                              ),
                            );
                            Navigator.pop(context, true);
                          } on PostgrestException {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("यह नंबर पहले से दर्ज है"),
                              ),
                            );
                          } on ClientException {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("इंटरनेट चेक करे")),
                            );
                          }
                          setState(() {
                            buttonEnabled = true;
                          });
                        }
                      }
                    : null,

                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(112, 56),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text("जोड़े"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class MyInputForm extends StatelessWidget {
//   final String label;

//   const MyInputForm({super.key, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       decoration: InputDecoration(
//         border: OutlineInputBorder(),
//         labelText: label,
//       ),
//     );
//   }
// }
