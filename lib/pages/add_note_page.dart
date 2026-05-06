import 'package:flutter/material.dart';
import 'package:php_api_noteapp/api/crud.dart';
import 'package:php_api_noteapp/utilities/app_storage.dart';
import 'package:php_api_noteapp/utilities/constants.dart';
import 'package:php_api_noteapp/utilities/input_validation.dart';
import 'package:php_api_noteapp/widgets/logging_button.dart';
import 'package:php_api_noteapp/widgets/logging_text_field.dart';
import 'package:php_api_noteapp/widgets/snackbar_message.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  Future<void> addNote() async {
    if (_isLoading) return;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final user = await AppStorage.getUser();
      if (user == null) {
        if (!mounted) return;
        showMessage(context, "User not found");
        setState(() => _isLoading = false);
        return;
      }
      final response = await Crud.postRequest(notesAddLink, {
        "userId": user['id'].toString(),
        "title": _titleController.text,
        "content": _contentController.text,
      });

      if (mounted) {
        if (response['status'] == "success") {
          showMessage(context, "Note added successfully");
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil("/home", (route) => false);
        } else {
          showMessage(context, "Adding note failed");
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
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Note"), backgroundColor: Colors.blue),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LoggingTextField(
                controller: _titleController,
                hint: "title",
                validator: Validation.emptyValidation,
              ),
              SizedBox(height: 20),
              LoggingTextField(
                controller: _contentController,
                hint: "content",
                validator: Validation.emptyValidation,
              ),
              SizedBox(height: 20),
              LoggingButton(
                onPressed: () async {
                  await addNote();
                },
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text("Add Note"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
