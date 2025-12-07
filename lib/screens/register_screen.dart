import 'package:flutter/material.dart';
import '../widgets/my_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _login = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Реєстрація")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset("assets/register.png", height: 150),
              const SizedBox(height: 20),

              MyTextField(
                controller: _name,
                hint: "Ім’я",
                validator: (v) => v!.isEmpty ? "Введіть ім’я" : null,
              ),
              const SizedBox(height: 16),

              MyTextField(
                controller: _login,
                hint: "Логін",
                validator: (v) => v!.isEmpty ? "Введіть логін" : null,
              ),
              const SizedBox(height: 16),

              MyTextField(
                controller: _password,
                obscure: true,
                hint: "Пароль",
                validator: (v) =>
                v!.length < 6 ? "Пароль має містити мін 6 символів" : null,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Реєстрація успішна!")),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text("Зареєструватись"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
