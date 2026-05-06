import 'package:flutter/material.dart';
import 'package:php_api_noteapp/api/crud.dart';
import 'package:php_api_noteapp/models/note.dart';
import 'package:php_api_noteapp/pages/edit_note_page.dart';
import 'package:php_api_noteapp/utilities/app_storage.dart';
import 'package:php_api_noteapp/utilities/constants.dart';
import 'package:php_api_noteapp/widgets/note_card.dart';
import 'package:php_api_noteapp/widgets/snackbar_message.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<Map<String, dynamic>> _notes;

  Future<Map<String, dynamic>> getNotes() async {
    try {
      final user = await AppStorage.getUser();
      if (user == null) {
        return {"status": "failed", "message": "User not found"};
      }
      return await Crud.postRequest(notesViewLink, {
        'userId': user['id'].toString(),
      });
    } catch (e) {
      return {"status": "failed", "message": "Connection Error"};
    }
  }

  Future<Map<String, dynamic>> deleteNote(int id) async {
    try {
      final user = await AppStorage.getUser();
      if (user == null) {
        if (mounted) {
          showMessage(context, "User not found");
        }
        return {"status": "failed", "message": "User not found"};
      }
      final response = await Crud.postRequest(notesDeleteLink, {
        'id': id.toString(),
        'userId': user['id'].toString(),
      });

      if (!mounted) return response;

      if (response['status'] == 'success') {
        showMessage(context, "Note deleted successfully");
        setState(() {
          _notes = getNotes();
        });
      } else {
        showMessage(context, response['message'] ?? "Delete Failed");
      }
      return response;
    } catch (e) {
      if (mounted) {
        showMessage(context, "Something went wrong");
      }
      return {"status": "failed", "message": "Connection Error"};
    }
  }

  @override
  initState() {
    _notes = getNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () async {
              await AppStorage.logout();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil("/login", (route) => false);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/addNote");
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: FutureBuilder(
          future: _notes,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error"));
            }
            if (!snapshot.hasData || snapshot.data!['status'] != 'success') {
              return Center(child: Text("No notes"));
            }

            List notes = snapshot.data!['data'];
            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) => NoteCard(
                note: Note.fromJson(notes[index]),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => EditNotePage(
                        id: notes[index]['id'],
                        title: notes[index]['title'],
                        content: notes[index]['content'],
                      ),
                    ),
                  );
                },
                onDelete: () => deleteNote(notes[index]['id']),
              ),
            );
          },
        ),
      ),
    );
  }
}
