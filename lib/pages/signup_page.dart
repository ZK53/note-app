import 'package:flutter/material.dart';
import 'package:php_api_noteapp/api/crud.dart';
import 'package:php_api_noteapp/utilities/app_storage.dart';
import 'package:php_api_noteapp/utilities/constants.dart';
import 'package:php_api_noteapp/utilities/input_validation.dart';
import 'package:php_api_noteapp/widgets/logging_button.dart';
import 'package:php_api_noteapp/widgets/logging_text_field.dart';
import 'package:php_api_noteapp/widgets/snackbar_message.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> signup(BuildContext context) async {
    if (_isLoading) return;
    if (!_fromKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final response = await Crud.postRequest(signupLink, {
        "username": _usernameController.text.trim(),
        "email": _emailController.text.trim(),
        "password": _passwordController.text.trim(),
      });

      if (mounted) {
        if (response['status'] == "success") {
          await AppStorage.saveUser(response['data']);
          showMessage(context, "Account created successfully");
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil("/home", (route) => false);
        } else {
          showMessage(context, response['message'] ?? "Signup failed");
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
    _usernameController.dispose();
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
            key: _fromKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_add, size: 50),
                  SizedBox(height: 30),
                  LoggingTextField(
                    validator: Validation.usernameValidator,
                    controller: _usernameController,
                    hint: "Username",
                  ),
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
                      Text("Already have account?"),
                      SizedBox(width: 5),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, "/login");
                        },
                        child: Text(
                          "Login",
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
                        : Text("Sign UP"),
                    onPressed: () async {
                      await signup(context);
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
