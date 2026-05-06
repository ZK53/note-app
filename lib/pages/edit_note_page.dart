import 'package:flutter/material.dart';
import 'package:php_api_noteapp/api/crud.dart';
import 'package:php_api_noteapp/utilities/app_storage.dart';
import 'package:php_api_noteapp/utilities/constants.dart';
import 'package:php_api_noteapp/utilities/input_validation.dart';
import 'package:php_api_noteapp/widgets/logging_button.dart';
import 'package:php_api_noteapp/widgets/logging_text_field.dart';
import 'package:php_api_noteapp/widgets/snackbar_message.dart';

class EditNotePage extends StatefulWidget {
  final int id;
  final String title;
  final String content;
  const EditNotePage({
    super.key,
    required this.title,
    required this.content,
    required this.id,
  });

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  Future<void> editNote() async {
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
      final response = await Crud.postRequest(notesEditLink, {
        "id": widget.id.toString(),
        "userId": user['id'].toString(),
        "title": _titleController.text.toString(),
        "content": _contentController.text.toString(),
      });

      if (mounted) {
        if (response['status'] == "success") {
          showMessage(context, "Note edited successfully");
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil("/home", (route) => false);
        } else {
          showMessage(context, "Editing note failed");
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
  void initState() {
    _titleController.text = widget.title;
    _contentController.text = widget.content;
    super.initState();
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
      appBar: AppBar(title: Text("Edit Note"), backgroundColor: Colors.blue),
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
                  await editNote();
                },
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text("Save Note"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
