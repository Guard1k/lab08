import 'package:flutter/material.dart';
import '../widgets/my_text_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _login = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Відновлення паролю")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset("assets/reset.png", height: 150),
              const SizedBox(height: 20),

              MyTextField(
                controller: _login,
                hint: "Логін або email",
                validator: (v) => v!.isEmpty ? "Введіть логін" : null,
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Посилання на скидання відправлено")),
                    );
                  }
                },
                child: const Text("Відновити"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
