import 'package:flutter/material.dart';
import 'package:php_api_noteapp/pages/add_note_page.dart';
import 'package:php_api_noteapp/pages/home_page.dart';
import 'package:php_api_noteapp/pages/login_page.dart';
import 'package:php_api_noteapp/pages/signup_page.dart';
import 'package:php_api_noteapp/utilities/app_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final user = await AppStorage.getUser();

  runApp(MyApp(isLogged: user != null));
}

class MyApp extends StatelessWidget {
  final bool isLogged;

  const MyApp({super.key, required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: isLogged ? "/home" : "/login",
      routes: {
        "/login": (context) => LoginPage(),
        "/signup": (context) => SignupPage(),
        "/home": (context) => HomePage(),
        "/addNote": (context) => AddNotePage(),
      },
    );
  }
}
