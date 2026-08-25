import 'package:flutter/material.dart';
import 'package:masterapp/backend/add_record_system.dart';
import 'package:http/http.dart' show ClientException;
import 'package:masterapp/pages/view_records.dart' show appRebuildNotifier;

class AddRecord extends StatefulWidget {
  const AddRecord({super.key});

  @override
  State<AddRecord> createState() => _AddRecordState();
}

class _AddRecordState extends State<AddRecord> {
  late final TextEditingController weightController,
      fatController,
      priceController;
  late final GlobalKey<FormState> _formKey;

  void priceControllerController() {
    priceController.text =
        (double.parse(weightController.text) *
                double.parse(fatController.text) *
                8)
            .toString();
  }

  @override
  void initState() {
    super.initState();
    weightController = TextEditingController();
    fatController = TextEditingController();
    priceController = TextEditingController();
    weightController.text = "0";
    fatController.text = "0";
    priceController.text = "0";
    _formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    weightController.dispose();
    fatController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customerDetail =
        (ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{})
            as Map;
    return Scaffold(
      appBar: AppBar(title: Text(customerDetail["name"]), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            spacing: 20,
            mainAxisAlignment: .center,
            children: [
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Container(
                      height: 55,
                      alignment: .center,
                      color: ThemeData().primaryColor.withAlpha(150),
                      child: const Text(
                        "वज़न",
                        textAlign: .center,
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      onChanged: (value) {
                        if (double.tryParse(value) != null) {
                          priceControllerController();
                        }
                      },
                      validator: (value) {
                        if (value == null ||
                            double.tryParse(value) == null ||
                            double.parse(value) <= 0) {
                          return "वज़न गलत है";
                        }
                        return null;
                      },
                      maxLength: 3,
                      keyboardType: .number,
                      textAlign: .center,
                      style: const TextStyle(fontSize: 22),
                      controller: weightController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.water_drop_rounded),
                        counterText: "",
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      alignment: .center,
                      color: ThemeData().primaryColor.withAlpha(150),
                      child: const Text(
                        "फेट",
                        textAlign: .center,
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      maxLength: 6,
                      controller: fatController,
                      keyboardType: .number,
                      onChanged: (value) {
                        if (double.tryParse(value) != null) {
                          if (double.parse(value) > 10) {
                            fatController.text = "10";
                          }
                          priceControllerController();
                        }
                      },
                      validator: (value) {
                        if (value == null ||
                            double.tryParse(value) == null ||
                            double.parse(value) <= 0) {
                          return "फैट गलत है";
                        }
                        return null;
                      },
                      textAlign: .center,
                      style: const TextStyle(fontSize: 22),

                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.opacity_rounded),
                        border: OutlineInputBorder(),
                        counterText: "",
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      alignment: .center,
                      color: ThemeData().primaryColor.withAlpha(150),
                      child: const Text(
                        "राशि",
                        textAlign: .center,
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      // initialValue: "0",
                      validator: (value) {
                        if (value == null ||
                            double.tryParse(value) == null ||
                            double.parse(value) <= 0) {
                          return "राशि गलत है";
                        }
                        return null;
                      },

                      maxLength: 10,
                      keyboardType: .number,
                      controller: priceController,
                      textAlign: .center,
                      style: const TextStyle(fontSize: 22),

                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        counterText: "",
                        suffixIcon: Icon(Icons.currency_rupee),
                      ),
                    ),
                  ),
                ],
              ),
              FilledButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final weight = weightController.text.trim();
                    final fat = fatController.text.trim();
                    final price = priceController.text.trim();
                    try {
                      await addRecord({
                        "weight": weight,
                        "fat": fat,
                        "amount": price,
                        "phone": customerDetail["phone"],
                      });
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("एंट्री जोड़ दी गयी है")),
                      );
                      appRebuildNotifier.value++;
                      Navigator.of(context).pop();
                    } on ClientException {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("इंटरनेट चेक करे")),
                      );
                    }
                  }
                },
                child: const Text("Done", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
