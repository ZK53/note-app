import 'package:flutter/material.dart';
import 'package:php_api_noteapp/api/crud.dart';
import 'package:php_api_noteapp/utilities/app_storage.dart';
import 'package:php_api_noteapp/utilities/constants.dart';
import 'package:php_api_noteapp/utilities/input_validation.dart';
import 'package:php_api_noteapp/widgets/logging_button.dart';
import 'package:php_api_noteapp/widgets/logging_text_field.dart';
import 'package:php_api_noteapp/widgets/snackbar_message.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> login() async {
    if (_isLoading) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final response = await Crud.postRequest(loginLink, {
        "email": _emailController.text.trim(),
        "password": _passwordController.text.trim(),
      });

      if (mounted) {
        if (response['status'] == 'success') {
          await AppStorage.saveUser(response['data']);
          showMessage(context, "Login successful");

          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil("/home", (route) => false);
        } else {
          showMessage(context, response['message'] ?? "Login failed");
        }
      }
    } catch (e) {
      if (mounted) {
        showMessage(context, "Something went wrong");
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person, size: 50),
                  SizedBox(height: 30),
                  LoggingTextField(
                    validator: Validation.emailValidator,
                    controller: _emailController,
                    hint: "Email",
                  ),
                  SizedBox(height: 30),
                  LoggingTextField(
                    validator: Validation.passwordValidator,
                    controller: _passwordController,
                    hint: "Password",
                    isSecured: true,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("Don't have account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/signup');
                        },
                        child: Text(
                          "Sign UP",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                  LoggingButton(
                    child: _isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text("Login"),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        await login();
                      }
                    },
                  ),

                  SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
