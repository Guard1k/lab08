import 'package:flutter/material.dart';
import '../widgets/my_text_field.dart';
import 'register_screen.dart';
import 'reset_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Авторизація")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset(
                "assets/login.png",
                height: 150,
              ),
              const SizedBox(height: 20),

              MyTextField(
                controller: _loginController,
                hint: "Логін",
                validator: (v) =>
                v!.isEmpty ? "Введіть логін" : null,
              ),
              const SizedBox(height: 16),

              MyTextField(
                controller: _passwordController,
                hint: "Пароль",
                obscure: true,
                validator: (v) =>
                v!.length < 6 ? "Пароль має містити мінімум 6 символів" : null,
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Успішний вхід!")),
                    );
                  }
                },
                child: const Text("Увійти"),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()));
                },
                child: const Text("Створити акаунт"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ResetPasswordScreen()));
                },
                child: const Text("Забули пароль?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
